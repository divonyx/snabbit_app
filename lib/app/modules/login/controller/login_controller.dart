import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../reusability/shared/app_snackbar.dart';
import '../../../routes/app_pages.dart';

class Country {
  final String name;
  final String flag; // emoji flag
  final String code; // ISO code
  final String dialCode;
  final int length; // required mobile number length

  const Country({
    required this.name,
    required this.flag,
    required this.code,
    required this.dialCode,
    required this.length,
  });
}

class LoginController extends GetxController {
  static const List<Country> countries = [
    Country(
      name: 'India',
      flag: '🇮🇳',
      code: 'IN',
      dialCode: '+91',
      length: 10,
    ),
    Country(
      name: 'United States',
      flag: '🇺🇸',
      code: 'US',
      dialCode: '+1',
      length: 10,
    ),
    Country(
      name: 'Canada',
      flag: '🇨🇦',
      code: 'CA',
      dialCode: '+1',
      length: 10,
    ),
    Country(
      name: 'United Kingdom',
      flag: '🇬🇧',
      code: 'GB',
      dialCode: '+44',
      length: 10,
    ),
    Country(name: 'UAE', flag: '🇦🇪', code: 'AE', dialCode: '+971', length: 9),
    Country(
      name: 'Saudi Arabia',
      flag: '🇸🇦',
      code: 'SA',
      dialCode: '+966',
      length: 9,
    ),
    Country(
      name: 'Qatar',
      flag: '🇶🇦',
      code: 'QA',
      dialCode: '+974',
      length: 8,
    ),
    Country(
      name: 'Kuwait',
      flag: '🇰🇼',
      code: 'KW',
      dialCode: '+965',
      length: 8,
    ),
    Country(
      name: 'Australia',
      flag: '🇦🇺',
      code: 'AU',
      dialCode: '+61',
      length: 9,
    ),
    Country(
      name: 'Singapore',
      flag: '🇸🇬',
      code: 'SG',
      dialCode: '+65',
      length: 8,
    ),
    Country(
      name: 'Nepal',
      flag: '🇳🇵',
      code: 'NP',
      dialCode: '+977',
      length: 10,
    ),
    Country(
      name: 'Bangladesh',
      flag: '🇧🇩',
      code: 'BD',
      dialCode: '+880',
      length: 10,
    ),
    Country(
      name: 'Pakistan',
      flag: '🇵🇰',
      code: 'PK',
      dialCode: '+92',
      length: 10,
    ),
    Country(
      name: 'Sri Lanka',
      flag: '🇱🇰',
      code: 'LK',
      dialCode: '+94',
      length: 9,
    ),
  ];

  final phoneController = TextEditingController();
  final focusNode = FocusNode();

  final phone = ''.obs;
  final phoneError = ''.obs;
  final selectedCountry = countries.first.obs;

  String get countryCode => selectedCountry.value.dialCode;
  int get requiredPhoneLength => selectedCountry.value.length;
  bool get isValid =>
      phone.value.length == requiredPhoneLength &&
      (selectedCountry.value.code != 'IN' ||
          RegExp(r'^[6-9]').hasMatch(phone.value));

  /// Digits only + max length of the selected country
  late final List<TextInputFormatter> phoneInputFormatters = [
    FilteringTextInputFormatter.digitsOnly,
    TextInputFormatter.withFunction((oldValue, newValue) {
      return newValue.text.length <= requiredPhoneLength ? newValue : oldValue;
    }),
  ];

  void selectCountry(Country country) {
    selectedCountry.value = country;
    phoneError.value = '';
    if (phone.value.length > country.length) {
      final trimmed = phone.value.substring(0, country.length);
      phoneController.value = TextEditingValue(
        text: trimmed,
        selection: TextSelection.collapsed(offset: trimmed.length),
      );
      phone.value = trimmed;
    }
  }

  void onPhoneChanged(String value) {
    phone.value = value;
    if (phoneError.value.isNotEmpty) {
      phoneError.value = '';
    }
  }

  void clearPhone() {
    phoneController.clear();
    phone.value = '';
    phoneError.value = '';
  }

  bool validate() {
    final val = phone.value.trim();
    if (val.isEmpty) {
      phoneError.value = 'please_enter_mobile_number'.tr;
      focusNode.requestFocus();
      return false;
    }
    if (val.length != requiredPhoneLength) {
      phoneError.value =
          'please_enter_valid_mobile'.trParams({'digits': '$requiredPhoneLength'});
      focusNode.requestFocus();
      return false;
    }
    if (selectedCountry.value.code == 'IN' && !RegExp(r'^[6-9]').hasMatch(val)) {
      phoneError.value = 'mobile_number_start_digits'.tr;
      focusNode.requestFocus();
      return false;
    }
    phoneError.value = '';
    return true;
  }

  void onProceed() {
    if (!validate()) return;
    FocusManager.instance.primaryFocus?.unfocus();
    Get.toNamed(
      Routes.VERIFY_OTP,
      arguments: {'dialCode': countryCode, 'phone': phone.value},
    );
  }

  @override
  void onClose() {
    phoneController.dispose();
    focusNode.dispose();
    super.onClose();
  }
}
