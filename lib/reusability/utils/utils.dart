import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../app/routes/app_pages.dart';
import '../theme/app_colors.dart';
import '../theme/app_textstyle.dart';

/// App-wide helpers: local storage, session, navigation decision, loaders.
class Utils {
  final _storage = GetStorage();

  // ---------------------------------------------------------------------------
  // Generic storage helpers
  // ---------------------------------------------------------------------------
  dynamic getBox(String key) => _storage.read(key);
  dynamic setBox(String key, dynamic value) => _storage.write(key, value);
  dynamic removeBox(String key) => _storage.remove(key);

  /// Safe string read: never throws, returns '' when missing / "null".
  String _str(String key) {
    try {
      final v = _storage.read(key);
      if (v == null) return '';
      final s = v.toString().trim();
      return s == 'null' ? '' : s;
    } catch (_) {
      return '';
    }
  }

  // ---------------------------------------------------------------------------
  // Session
  // ---------------------------------------------------------------------------
  void setLogin(bool value) => _storage.write('is_login', value);

  bool getLogin() {
    try {
      return _storage.read('is_login') ?? false;
    } catch (_) {
      return false;
    }
  }

  String getToken() {
    final t = _str('token');
    return t.isEmpty ? '' : 'Bearer $t';
  }

  String getUserId() => _str('user_id');

  // ---------------------------------------------------------------------------
  // Profile
  // ---------------------------------------------------------------------------
  String getName() => _str('name');
  String getGender() => _str('gender');
  String getPhoneNo() => _str('phone_no');
  String getCountryCode() => _str('country_code');
  String getEmail() => _str('email');

  void saveProfile({
    required String name,
    required String gender,
    String? email,
    String? phoneNo,
    String? countryCode,
  }) {
    setBox('name', name);
    setBox('gender', gender);
    if (email != null) setBox('email', email);
    if (phoneNo != null) setBox('phone_no', phoneNo);
    if (countryCode != null) setBox('country_code', countryCode);
  }

  // ---------------------------------------------------------------------------
  // Location
  // ---------------------------------------------------------------------------
  String getAddress() => _str('address');
  double? getLatitude() => double.tryParse(_str('latitude'));
  double? getLongitude() => double.tryParse(_str('longitude'));

  void saveLocation({
    required String address,
    required double latitude,
    required double longitude,
  }) {
    setBox('address', address);
    setBox('latitude', latitude);
    setBox('longitude', longitude);
    // New pin = old flat / building / label no longer apply.
    // (Complete Details saves them again right after this call.)
    for (final k in ['flat_no', 'building_name', 'address_label']) {
      removeBox(k);
    }
  }

  // ---------------------------------------------------------------------------
  // Saved addresses (Home > location > "Saved Address" sheet)
  // ---------------------------------------------------------------------------
  /// Each item: id, label, flat, building, address, lat, lng.
  /// TODO: replace with the API list.
  List<Map<String, dynamic>> getSavedAddresses() {
    final raw = getBox('saved_addresses');
    final list = <Map<String, dynamic>>[];
    if (raw is List) {
      for (final e in raw) {
        if (e is Map) list.add(Map<String, dynamic>.from(e));
      }
    }
    // Address saved before this list existed: show it as the only entry.
    if (list.isEmpty && getAddress().isNotEmpty) {
      list.add({
        'id': 'current',
        'label': _str('address_label'),
        'flat': _str('flat_no'),
        'building': _str('building_name'),
        'address': getAddress(),
        'lat': getLatitude(),
        'lng': getLongitude(),
      });
    }
    return list;
  }

  String getSelectedAddressId() {
    final id = _str('selected_address_id');
    return id.isEmpty ? 'current' : id;
  }

  /// Adds an address and makes it the selected one.
  void addSavedAddress({
    required String label,
    required String flat,
    required String building,
    required String address,
    required double latitude,
    required double longitude,
  }) {
    final list = getSavedAddresses()
        .map((e) => e['id'] == 'current' ? {...e, 'id': 'first'} : e)
        .toList();
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final item = {
      'id': id,
      'label': label,
      'flat': flat,
      'building': building,
      'address': address,
      'lat': latitude,
      'lng': longitude,
    };
    list.add(item);
    setBox('saved_addresses', list);
    setBox('selected_address_id', id);
    _applyAddress(item);
  }

  void selectSavedAddress(String id) {
    final item = getSavedAddresses().firstWhere(
      (e) => e['id'] == id,
      orElse: () => <String, dynamic>{},
    );
    if (item.isEmpty) return;
    setBox('selected_address_id', id);
    _applyAddress(item);
  }

  void _applyAddress(Map<String, dynamic> a) {
    saveLocation(
      address: (a['address'] ?? '').toString(),
      latitude: (a['lat'] as num?)?.toDouble() ?? 0,
      longitude: (a['lng'] as num?)?.toDouble() ?? 0,
    );
    void put(String key, dynamic v) {
      final s = (v ?? '').toString();
      s.isEmpty ? removeBox(key) : setBox(key, s);
    }

    put('flat_no', a['flat']);
    put('building_name', a['building']);
    put('address_label', a['label']);
  }

  /// Home header: bold title + grey second line.
  /// With details: label ("Home" / "xyz") + "flat, building".
  /// Without: first part of the address + the rest.
  ({String title, String subtitle}) getAddressLines() {
    final label = _str('address_label');
    final flat = _str('flat_no');
    final building = _str('building_name');
    final sub = [flat, building].where((e) => e.isNotEmpty).join(', ');
    if (label.isNotEmpty) return (title: label, subtitle: sub);

    final parts = getAddress()
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
    if (parts.isEmpty) return (title: '', subtitle: '');
    return (title: parts.first, subtitle: parts.skip(1).join(', '));
  }

  // ---------------------------------------------------------------------------
  // Where should the user go next? (use after OTP and on splash)
  // login -> location -> register_success -> home
  // ---------------------------------------------------------------------------
  bool get hasLocation => getAddress().isNotEmpty;

  String nextRoute() {
    if (!getLogin()) return Routes.LOGIN;
    if (!hasLocation) return Routes.LOCATION;
    return Routes.DASHBOARD;
  }

  void logOutData() {
    const keys = [
      'is_login',
      'token',
      'user_id',
      'name',
      'gender',
      'phone_no',
      'country_code',
      'address',
      'latitude',
      'longitude',
      'saved_addresses',
      'selected_address_id',
      'flat_no',
      'building_name',
      'address_label',
      'home_details',
      'home_details_done',
      'is_serviceable',
    ];
    for (final k in keys) {
      _storage.remove(k);
    }
    setLogin(false);
    Get.offAllNamed(Routes.LOGIN);
  }

  // ---------------------------------------------------------------------------
  // UI helpers
  // ---------------------------------------------------------------------------
  static void showLoadingDialog() {
    Get.dialog(
      const Center(
        child: CircularProgressIndicator(color: AppColors.appPrimaryColor),
      ),
      barrierDismissible: false,
    );
  }

  static void hideLoadingDialog() {
    if (Get.isDialogOpen ?? false) Get.back();
  }

  static Widget loader() {
    return const Center(
      child: CircularProgressIndicator(color: AppColors.appPrimaryColor),
    );
  }

  static Widget noDataFound() {
    return Center(
      child: Text(
        'no_data_found'.tr,
        style: AppTextStyle.size16MediumAppBlackText,
      ),
    );
  }
}
