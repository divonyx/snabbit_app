import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import '../../../../reusability/shared/app_snackbar.dart';
import '../../../../reusability/utils/service_area.dart';
import '../../../../reusability/utils/utils.dart';
import '../../../routes/app_pages.dart';
import '../../dashboard/controller/dashboard_controller.dart';

class LocationController extends GetxController {
  /// Fallback map centre (Ahmedabad) until the real location is found.
  static const LatLng defaultCenter = LatLng(23.0225, 72.5714);
  static const double defaultZoom = 16;

  // Free OpenStreetMap geocoder (Nominatim). Keep requests low (debounced).
  static const String _host = 'nominatim.openstreetmap.org';
  static const Map<String, String> _headers = {
    'User-Agent': 'snabbit_app/1.0 (Flutter)',
    'Accept-Language': 'en',
  };

  final mapController = MapController();

  final address = ''.obs;
  final isMoving = false.obs; // user is dragging the map
  final isAddressLoading = true.obs;
  final isLocating = false.obs; // "Current Location" in progress

  /// Distance (km) between the user's real position and the pin.
  /// null = unknown (no permission / no fix yet).
  final distanceKm = Rxn<double>();
  Position? _userPos;

  /// Map centre = pin position. Plain field (not Rx) because it changes
  /// while the map is building.
  LatLng _center = defaultCenter;
  bool _mapReady = false;

  /// Where the map starts (saved location when we come from Home).
  LatLng initialCenter = defaultCenter;
  bool _hasSavedLocation = false;

  bool fromHome = false;
  bool addAddress = false;
  bool fromYourExperts = false;
  bool isEditing = false;
  String? editAddressId;
  Map<String, dynamic>? editItem;

  /// "Current Location" was tapped on the search screen: jump to GPS.
  bool _useGps = false;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    fromHome = args is Map && args['fromHome'] == true;
    addAddress = args is Map && args['addAddress'] == true;
    fromYourExperts = args is Map && args['fromYourExperts'] == true;
    _useGps = args is Map && args['useGps'] == true;
    isEditing = args is Map && args['isEditing'] == true;
    editAddressId = args is Map ? args['editAddressId']?.toString() : null;
    if (args is Map && args['editItem'] is Map) {
      editItem = Map<String, dynamic>.from(args['editItem']);
    }

    // Start point: the place picked on the search screen, else saved location.
    double? lat = args is Map ? (args['lat'] as num?)?.toDouble() : null;
    double? lng = args is Map ? (args['lng'] as num?)?.toDouble() : null;
    if (!_useGps && (lat == null || lng == null)) {
      lat = Utils().getLatitude();
      lng = Utils().getLongitude();
    }
    if (!_useGps && lat != null && lng != null) {
      _hasSavedLocation = true;
      initialCenter = LatLng(lat, lng);
      _center = initialCenter;
      if (args is Map && args['address'] != null) {
        address.value = args['address'].toString();
      }
    }
  }

  Future<void> onSearchTap() async {
    final res = await Get.toNamed(
      Routes.LOCATION,
      arguments: {
        'fromHome': fromHome,
        'addAddress': addAddress,
        'isEditing': isEditing,
        'editAddressId': editAddressId,
        'editItem': editItem,
        'forSearch': true,
      },
    );
    if (res is Map) {
      if (res['useGps'] == true) {
        useCurrentLocation();
      } else if (res['lat'] != null && res['lng'] != null) {
        final lat = (res['lat'] as num).toDouble();
        final lng = (res['lng'] as num).toDouble();
        final addr = (res['address'] ?? '').toString();
        final t = (res['title'] ?? '').toString();
        _hasSavedLocation = true;
        if (addr.isNotEmpty) address.value = addr;
        if (t.isNotEmpty && editItem != null) {
          editItem!['building'] = t;
        }
        _moveTo(LatLng(lat, lng));
      }
    }
  }

  String get displayTitle {
    if (isMoving.value) return 'move_pin'.tr;
    final b = (editItem?['building'] ?? '').toString().trim();
    if (b.isNotEmpty && (address.value.isEmpty || address.value.contains(b))) {
      return b;
    }
    if (address.value.isNotEmpty) {
      final split = address.value.split(',');
      return split.first.trim();
    }
    final l = (editItem?['label'] ?? '').toString().trim();
    if (l.isNotEmpty) return l;
    return 'move_pin'.tr;
  }

  Timer? _moveDebounce;
  int _addressReq = 0;

  bool get canConfirm =>
      !isMoving.value && !isAddressLoading.value && address.value.isNotEmpty;

  // ---------------------------------------------------------------------------
  // Map events
  // ---------------------------------------------------------------------------
  void onMapReady() {
    _mapReady = true;
    if (_hasSavedLocation) {
      // Start point known: just show its address, don't jump to GPS.
      _scheduleAddressLookup(delay: const Duration(milliseconds: 300));
      WidgetsBinding.instance.addPostFrameCallback((_) => _loadUserPosition());
    } else {
      // Run after this frame so Rx updates never happen while the map builds.
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => useCurrentLocation(silent: !_useGps),
      );
    }
  }

  void onPositionChanged(MapCamera camera, bool hasGesture) {
    _center = camera.center;
    if (hasGesture && !isMoving.value) isMoving.value = true;
    _scheduleAddressLookup();
  }

  void _scheduleAddressLookup({
    Duration delay = const Duration(milliseconds: 600),
  }) {
    _moveDebounce?.cancel();
    _moveDebounce = Timer(delay, () {
      isMoving.value = false;
      _fetchAddress();
    });
  }

  void _moveTo(LatLng point, {double zoom = 17}) {
    if (!_mapReady) return;
    _center = point;
    mapController.move(point, zoom);
    _scheduleAddressLookup(delay: const Duration(milliseconds: 300));
  }

  // ---------------------------------------------------------------------------
  // Reverse geocoding (pin -> address)
  // ---------------------------------------------------------------------------
  Future<void> _fetchAddress() async {
    final req = ++_addressReq;
    final point = _center;
    isAddressLoading.value = true;

    try {
      final uri = Uri.https(_host, '/reverse', {
        'format': 'jsonv2',
        'lat': '${point.latitude}',
        'lon': '${point.longitude}',
        'zoom': '18',
        'addressdetails': '1',
      });
      final res = await http
          .get(uri, headers: _headers)
          .timeout(const Duration(seconds: 10));
      if (req != _addressReq) return;

      if (res.statusCode == 200) {
        address.value = _formatAddress(
          jsonDecode(res.body) as Map<String, dynamic>,
        );
      } else {
        address.value = 'selected_location'.tr;
      }
    } catch (_) {
      if (req != _addressReq) return;
      address.value = 'selected_location'.tr;
    } finally {
      if (req == _addressReq) {
        isAddressLoading.value = false;
        _updateDistance();
      }
    }
  }

  /// Quietly reads the user's position (no permission prompt) so we can show
  /// "Your current location is X km away".
  Future<void> _loadUserPosition() async {
    try {
      final p = await Geolocator.checkPermission();
      if (p == LocationPermission.denied ||
          p == LocationPermission.deniedForever) {
        return;
      }
      _userPos =
          await Geolocator.getLastKnownPosition() ??
          await Geolocator.getCurrentPosition(
            locationSettings: const LocationSettings(
              accuracy: LocationAccuracy.medium,
              timeLimit: Duration(seconds: 10),
            ),
          );
      _updateDistance();
    } catch (_) {}
  }

  void _updateDistance() {
    final u = _userPos;
    if (u == null) return;
    distanceKm.value =
        Geolocator.distanceBetween(
          u.latitude,
          u.longitude,
          _center.latitude,
          _center.longitude,
        ) /
        1000;
  }

  String _formatAddress(Map<String, dynamic> data) {
    final a = data['address'];
    if (a is Map) {
      String? pick(List<String> keys) {
        for (final k in keys) {
          final v = a[k];
          if (v is String && v.trim().isNotEmpty) return v.trim();
        }
        return null;
      }

      final parts = <String>[];
      for (final p in [
        pick(['road', 'pedestrian', 'footway']),
        pick(['neighbourhood', 'suburb', 'residential', 'city_district']),
        pick(['city', 'town', 'village', 'county']),
        pick(['state']),
      ]) {
        if (p != null && !parts.contains(p)) parts.add(p);
      }
      if (parts.isNotEmpty) return parts.join(', ');
    }

    final display = data['display_name'];
    if (display is String && display.isNotEmpty) return display;
    return 'selected_location'.tr;
  }

  // ---------------------------------------------------------------------------
  // Current location (GPS)
  // ---------------------------------------------------------------------------
  Future<void> useCurrentLocation({bool silent = false}) async {
    if (isLocating.value) return;
    isLocating.value = true;

    try {
      final ok = await _ensurePermission(silent: silent);
      if (!ok) return;

      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 15),
        ),
      );
      _userPos = pos;
      _moveTo(LatLng(pos.latitude, pos.longitude));
    } catch (_) {
      if (!silent) AppSnackbar.error('location_fetch_failed'.tr);
    } finally {
      isLocating.value = false;
      // Make sure the address for whatever the pin shows now gets loaded.
      _scheduleAddressLookup(delay: const Duration(milliseconds: 300));
    }
  }

  Future<bool> _ensurePermission({required bool silent}) async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      if (!silent) {
        AppSnackbar.warning('location_services_off'.tr);
        await Geolocator.openLocationSettings();
      }
      return false;
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied) {
      if (!silent) AppSnackbar.warning('location_permission_denied'.tr);
      return false;
    }
    if (permission == LocationPermission.deniedForever) {
      if (!silent) {
        AppSnackbar.warning('location_permission_forever'.tr);
        await Geolocator.openAppSettings();
      }
      return false;
    }
    return true;
  }

  // ---------------------------------------------------------------------------
  // Confirm
  // ---------------------------------------------------------------------------
  void onConfirm() {
    if (!canConfirm) return;
    FocusManager.instance.primaryFocus?.unfocus();

    final addr = address.value;

    // Not a Snabbit area: save it and let Home show "not live in your area".
    if (!ServiceArea.isServiceable(addr)) {
      if (addAddress) {
        AppSnackbar.warning('not_serviceable_here'.tr);
        return;
      }
      Utils().saveLocation(
        address: addr,
        latitude: _center.latitude,
        longitude: _center.longitude,
      );
      Utils().setBox('is_serviceable', false);
      AppSnackbar.info('not_serviceable_here'.tr);
      if (fromYourExperts) {
        Get.offAllNamed(Routes.DASHBOARD);
        if (Get.isRegistered<DashboardController>()) {
          Get.find<DashboardController>().changeTab(2);
        }
        Future.delayed(const Duration(milliseconds: 150), () {
          Get.toNamed(Routes.YOUR_EXPERTS);
        });
        return;
      }
      if (fromHome) {
        Get.offAllNamed(Routes.DASHBOARD);
      } else {
        Get.offAllNamed(Routes.REGISTER_SUCCESS);
      }
      return;
    }

    Get.toNamed(
      Routes.ADDRESS_DETAILS,
      arguments: {
        'address': addr,
        'lat': _center.latitude,
        'lng': _center.longitude,
        'fromHome': fromHome,
        'addAddress': addAddress,
        'isEditing': isEditing,
        'editAddressId': editAddressId,
        'editItem': editItem,
        'fromYourExperts': fromYourExperts,
      },
    );
  }

  void onBack() => Get.back();

  @override
  void onClose() {
    _moveDebounce?.cancel();
    mapController.dispose();
    super.onClose();
  }
}
