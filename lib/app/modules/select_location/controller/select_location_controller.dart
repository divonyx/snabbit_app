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
import '../../dashboard/controller/dashboard_controller.dart';

class PlaceResult {
  final String title;
  final String subtitle;
  final LatLng latLng;

  const PlaceResult({
    required this.title,
    required this.subtitle,
    required this.latLng,
  });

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

class SelectLocationController extends GetxController {
  static const String _host = 'nominatim.openstreetmap.org';
  static const Map<String, String> _headers = {
    'User-Agent': 'snabbit_app/1.0 (Flutter)',
    'Accept-Language': 'en',
  };

  final searchController = TextEditingController();
  final searchFocus = FocusNode();

  final results = <PlaceResult>[].obs;
  final isSearching = false.obs;

  bool fromHome = false;
  bool addAddress = false;
  bool fromYourExperts = false;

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
    fromYourExperts = args is Map && args['fromYourExperts'] == true;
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

  void selectResult(PlaceResult place) {
    searchFocus.unfocus();

    if (forSearch) {
      Get.back(
        result: {
          'lat': place.latLng.latitude,
          'lng': place.latLng.longitude,
          'address': place.fullText,
          'title': place.title,
        },
      );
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
          'fromYourExperts': fromYourExperts,
        },
      );
      return;
    }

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
    if (fromYourExperts) {
      Get.offAllNamed(Routes.DASHBOARD);
      if (Get.isRegistered<DashboardController>()) {
        Get.find<DashboardController>().changeTab(2);
      }
      Future.delayed(const Duration(milliseconds: 150), () {
        Get.toNamed(Routes.YOUR_EXPERTS);
      });
    } else if (fromHome) {
      Get.offAllNamed(Routes.DASHBOARD);
    } else {
      Get.offAllNamed(Routes.REGISTER_SUCCESS);
    }
  }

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
        'fromYourExperts': fromYourExperts,
      },
    );
  }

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
        'fromYourExperts': fromYourExperts,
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
