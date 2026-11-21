import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import '../../../../reusability/shared/app_snackbar.dart';
import '../../../../reusability/utils/service_area.dart';
import '../../../../reusability/utils/utils.dart';
import '../../../routes/app_pages.dart';

/// One row of the search results list.
class PlaceResult {
  final String title;
  final String subtitle;
  final LatLng latLng;

  const PlaceResult({
    required this.title,
    required this.subtitle,
    required this.latLng,
  });

  /// Everything we know about the place (used for the serviceability check).
  String get fullText => subtitle.isEmpty ? title : '$title, $subtitle';

  factory PlaceResult.fromJson(Map<String, dynamic> json) {
    final display = (json['display_name'] ?? '').toString();
    final parts = display.split(',').map((e) => e.trim()).toList();
    return PlaceResult(
      title: parts.isNotEmpty ? parts.first : display,
      subtitle: parts.length > 1 ? parts.sublist(1).join(' , ') : '',
      latLng: LatLng(
        double.parse(json['lat'].toString()),
        double.parse(json['lon'].toString()),
      ),
    );
  }
}

/// "Select location" screen: search box + Current Location + Locate on Map.
/// This is Routes.LOCATION (Home header and first-time flow both open it).
class SelectLocationController extends GetxController {
  // Free OpenStreetMap geocoder (Nominatim). Keep requests low (debounced).
  static const String _host = 'nominatim.openstreetmap.org';
  static const Map<String, String> _headers = {
    'User-Agent': 'snabbit_app/1.0 (Flutter)',
    'Accept-Language': 'en',
  };

  final searchController = TextEditingController();
  final searchFocus = FocusNode();

  final results = <PlaceResult>[].obs;
  final isSearching = false.obs;

  /// true when opened from the Home header ("Location v").
  bool fromHome = false;

  /// "+ Add address" from the Home sheet: extra address, no home details.
  bool addAddress = false;

  bool isEditing = false;
  String? editAddressId;
  Map<String, dynamic>? editItem;
  bool forSearch = false;

  Timer? _debounce;
  int _req = 0;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    fromHome = args is Map && args['fromHome'] == true;
    addAddress = args is Map && args['addAddress'] == true;
    isEditing = args is Map && args['isEditing'] == true;
    forSearch = args is Map && args['forSearch'] == true;
    editAddressId = args is Map ? args['editAddressId']?.toString() : null;
    if (args is Map && args['editItem'] is Map) {
      editItem = Map<String, dynamic>.from(args['editItem']);
    }
  }

  void onBack() => Get.back();

  // ---------------------------------------------------------------------------
  // Search
  // ---------------------------------------------------------------------------
  void onSearchChanged(String value) {
    _debounce?.cancel();
    final q = value.trim();
    if (q.length < 3) {
      _req++;
      results.clear();
      isSearching.value = false;
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 600), () => _search(q));
  }

  Future<void> _search(String query) async {
    final req = ++_req;
    isSearching.value = true;
    try {
      final uri = Uri.https(_host, '/search', {
        'format': 'jsonv2',
        'q': query,
        'limit': '6',
        'countrycodes': 'in',
      });
      final res = await http
          .get(uri, headers: _headers)
          .timeout(const Duration(seconds: 10));
      if (req != _req) return;

      if (res.statusCode == 200) {
        final list = jsonDecode(res.body) as List;
        results.assignAll(
          list
              .map((e) => PlaceResult.fromJson(e as Map<String, dynamic>))
              .toList(),
        );
      } else {
        results.clear();
      }
    } catch (_) {
      if (req == _req) results.clear();
    } finally {
      if (req == _req) isSearching.value = false;
    }
  }

  void clearSearch() {
    _debounce?.cancel();
    _req++;
    searchController.clear();
    results.clear();
    isSearching.value = false;
  }

  // ---------------------------------------------------------------------------
  // Actions
  // ---------------------------------------------------------------------------
  /// Tapped a search result.
  /// Serviceable -> map (confirm the exact pin). Not serviceable -> we save the
  /// place and Home shows "We're not live in your area yet".
  void selectResult(PlaceResult place) {
    searchFocus.unfocus();

    if (forSearch) {
      Get.back(result: {
        'lat': place.latLng.latitude,
        'lng': place.latLng.longitude,
        'address': place.fullText,
        'title': place.title,
      });
      return;
    }

    if (ServiceArea.isServiceable(place.fullText)) {
      Get.toNamed(
        Routes.LOCATION_MAP,
        arguments: {
          'lat': place.latLng.latitude,
          'lng': place.latLng.longitude,
          'address': place.fullText,
          'fromHome': fromHome,
          'addAddress': addAddress,
          'isEditing': isEditing,
          'editAddressId': editAddressId,
          'editItem': editItem,
        },
      );
      return;
    }

    // Adding an extra address: just tell the user, keep the current one.
    if (addAddress) {
      AppSnackbar.warning('not_serviceable_here'.tr);
      return;
    }

    Utils().saveLocation(
      address: place.fullText,
      latitude: place.latLng.latitude,
      longitude: place.latLng.longitude,
    );
    Utils().setBox('is_serviceable', false);
    AppSnackbar.info('not_serviceable_here'.tr);
    if (fromHome) {
      Get.offAllNamed(Routes.DASHBOARD);
    } else {
      Get.offAllNamed(Routes.REGISTER_SUCCESS);
    }
  }

  /// "Current Location": the map opens and jumps to the GPS position.
  void onCurrentLocation() {
    searchFocus.unfocus();
    if (forSearch) {
      Get.back(result: {'useGps': true});
      return;
    }
    Get.toNamed(
      Routes.LOCATION_MAP,
      arguments: {
        'useGps': true,
        'fromHome': fromHome,
        'addAddress': addAddress,
        'isEditing': isEditing,
        'editAddressId': editAddressId,
        'editItem': editItem,
      },
    );
  }

  /// "Locate on Map": the map opens at the saved location (or GPS).
  void onLocateOnMap() {
    searchFocus.unfocus();
    if (forSearch) {
      Get.back();
      return;
    }
    Get.toNamed(
      Routes.LOCATION_MAP,
      arguments: {
        'fromHome': fromHome,
        'addAddress': addAddress,
        'isEditing': isEditing,
        'editAddressId': editAddressId,
        'editItem': editItem,
      },
    );
  }

  @override
  void onClose() {
    _debounce?.cancel();
    searchController.dispose();
    searchFocus.dispose();
    super.onClose();
  }
}
