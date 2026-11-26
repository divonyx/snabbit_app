import 'dart:async';
import 'dart:io';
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
  // Wallet
  // ---------------------------------------------------------------------------
  int getWalletBalance() {
    final v = getBox('wallet_balance');
    return v != null ? int.tryParse(v.toString()) ?? 0 : 0;
  }

  int getWalletCash() {
    final v = getBox('wallet_cash');
    return v != null ? int.tryParse(v.toString()) ?? 0 : 0;
  }

  int getWalletBonus() {
    final v = getBox('wallet_bonus');
    return v != null ? int.tryParse(v.toString()) ?? 0 : 0;
  }

  List<Map<String, dynamic>> getWalletTransactions() {
    final raw = getBox('wallet_transactions');
    final list = <Map<String, dynamic>>[];
    if (raw is List) {
      for (final e in raw) {
        if (e is Map) list.add(Map<String, dynamic>.from(e));
      }
    }
    return list;
  }

  void addWalletTransaction({
    required int amount,
    required String type, // 'credit' or 'debit'
    required String title,
    required String method,
    int bonus = 0,
    String status = 'Success', // 'Success', 'Processing', 'Failed'
  }) {
    if (status == 'Success') {
      final cash = getWalletCash() + amount;
      final b = getWalletBonus() + bonus;
      setBox('wallet_cash', cash);
      setBox('wallet_bonus', b);
      setBox('wallet_balance', cash + b);
    }

    final list = getWalletTransactions();
    final now = DateTime.now();
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final hour = now.hour % 12 == 0 ? 12 : now.hour % 12;
    final minute = now.minute.toString().padLeft(2, '0');
    final period = now.hour >= 12 ? 'PM' : 'AM';
    final dateStr =
        '${now.day} ${months[now.month - 1]} ${now.year}, $hour:$minute $period';

    list.insert(0, {
      'id': 'TXN${now.millisecondsSinceEpoch}',
      'title': title,
      'amount': amount,
      'bonus': bonus,
      'type': type,
      'method': method,
      'date': dateStr,
      'timestamp': now.millisecondsSinceEpoch,
      'status': status,
    });
    setBox('wallet_transactions', list);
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
    // Address saved before this list existed: show it as the only entry if not explicitly cleared.
    if (raw == null && list.isEmpty && getAddress().isNotEmpty) {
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
    if (id.isNotEmpty) return id;
    final saved = getSavedAddresses();
    if (saved.isNotEmpty) return saved.first['id'].toString();
    return '';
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

  /// Updates an existing saved address.
  void updateSavedAddress({
    required String id,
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
    final index = list.indexWhere((e) => e['id'].toString() == id);
    final updated = {
      'id': id,
      'label': label,
      'flat': flat,
      'building': building,
      'address': address,
      'lat': latitude,
      'lng': longitude,
    };
    if (index >= 0) {
      list[index] = updated;
    } else {
      list.add(updated);
    }
    setBox('saved_addresses', list);
    if (getSelectedAddressId() == id || list.length == 1) {
      setBox('selected_address_id', id);
      _applyAddress(updated);
    }
  }

  /// Deletes a saved address by its ID.
  void deleteSavedAddress(String id) {
    final existing = getSavedAddresses();
    final list = existing.where((e) {
      final eId = e['id'].toString();
      if (eId == id) return false;
      if ((id == 'current' || id == 'first') && (eId == 'current' || eId == 'first')) {
        return false;
      }
      return true;
    }).toList();

    setBox('saved_addresses', list);

    if (list.isEmpty) {
      removeBox('selected_address_id');
      removeBox('address');
      removeBox('latitude');
      removeBox('longitude');
      removeBox('flat_no');
      removeBox('building_name');
      removeBox('address_label');
      setBox('is_serviceable', false);
    } else {
      final currentSelected = getSelectedAddressId();
      if (currentSelected == id ||
          (id == 'current' && currentSelected == 'first') ||
          (id == 'first' && currentSelected == 'current')) {
        selectSavedAddress(list.first['id'].toString());
      }
    }
  }

  void selectSavedAddress(String id) {
    final item = getSavedAddresses().firstWhere(
      (e) => e['id'].toString() == id.toString(),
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
  // Bookings (My Bookings)
  // ---------------------------------------------------------------------------
  List<Map<String, dynamic>> getBookings() {
    final raw = getBox('user_bookings');
    final list = <Map<String, dynamic>>[];
    if (raw is List) {
      for (final e in raw) {
        if (e is Map) list.add(Map<String, dynamic>.from(e));
      }
    }
    return list;
  }

  void addBooking(Map<String, dynamic> booking) {
    final list = getBookings();
    list.insert(0, booking);
    setBox('user_bookings', list);
  }

  void updateBookingStatus(String id, String status) {
    final list = getBookings();
    final idx = list.indexWhere((e) => e['id'] == id);
    if (idx != -1) {
      list[idx]['status'] = status;
      setBox('user_bookings', list);
    }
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
  // Notify on launch & Serviceable Area Notifications
  // ---------------------------------------------------------------------------
  List<Map<String, dynamic>> getNotifiedAreas() {
    final raw = getBox('notified_launch_areas');
    final list = <Map<String, dynamic>>[];
    if (raw is List) {
      for (final e in raw) {
        if (e is Map) list.add(Map<String, dynamic>.from(e));
      }
    }
    return list;
  }

  void registerNotifiedArea({
    required String address,
    required String area,
  }) {
    final list = getNotifiedAreas();
    final addrLower = address.trim().toLowerCase();
    final idx = list.indexWhere(
      (e) => (e['address'] ?? '').toString().trim().toLowerCase() == addrLower,
    );
    final nowStr = DateTime.now().toIso8601String();
    if (idx >= 0) {
      list[idx]['area'] = area;
      list[idx]['updatedAt'] = nowStr;
    } else {
      list.add({
        'address': address,
        'area': area,
        'registeredAt': nowStr,
        'isNotified': false,
      });
    }
    setBox('notified_launch_areas', list);
  }

  bool isAddressNotified(String address) {
    if (address.trim().isEmpty) return false;
    final list = getNotifiedAreas();
    final addrLower = address.trim().toLowerCase();
    return list.any((e) =>
        (e['address'] ?? '').toString().trim().toLowerCase() == addrLower);
  }

  void markAreaAsNotified(String address) {
    final list = getNotifiedAreas();
    final addrLower = address.trim().toLowerCase();
    for (final e in list) {
      if ((e['address'] ?? '').toString().trim().toLowerCase() == addrLower) {
        e['isNotified'] = true;
      }
    }
    setBox('notified_launch_areas', list);
  }

  List<String> getLaunchedAreas() {
    final raw = getBox('dynamic_launched_areas');
    final list = <String>[];
    if (raw is List) {
      for (final e in raw) {
        if (e != null && e.toString().trim().isNotEmpty) {
          list.add(e.toString().trim());
        }
      }
    }
    return list;
  }

  void addLaunchedArea(String area) {
    final list = getLaunchedAreas();
    final clean = area.trim();
    if (clean.isNotEmpty &&
        !list.any((e) => e.toLowerCase() == clean.toLowerCase())) {
      list.add(clean);
      setBox('dynamic_launched_areas', list);
    }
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

  /// Checks active internet connectivity by resolving DNS.
  static Future<bool> hasInternet() async {
    try {
      final result = await InternetAddress.lookup('google.com')
          .timeout(const Duration(seconds: 3));
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        return true;
      }
    } catch (_) {
      try {
        final fallback = await InternetAddress.lookup('cloudflare.com')
            .timeout(const Duration(seconds: 3));
        if (fallback.isNotEmpty && fallback[0].rawAddress.isNotEmpty) {
          return true;
        }
      } catch (_) {
        return false;
      }
    }
    return false;
  }
}
