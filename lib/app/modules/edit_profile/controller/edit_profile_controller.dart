import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../reusability/shared/app_snackbar.dart';
import '../../../../reusability/utils/utils.dart';
import '../../manage_account/controller/manage_account_controller.dart';
import '../../profile/controller/profile_controller.dart';

class EditProfileController extends GetxController {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();

  final selectedGender = 'Female'.obs;
  final isLoading = false.obs;

  final nameError = ''.obs;
  final emailError = ''.obs;
  final phoneError = ''.obs;
  final genderError = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadUserData();
  }

  void loadUserData() {
    final utils = Utils();

    final savedName = utils.getName();
    nameController.text = savedName.isNotEmpty ? savedName : 'Abcd';

    emailController.text = utils.getEmail();

    final savedPhone = utils.getPhoneNo();
    final dialCode = utils.getCountryCode();
    if (savedPhone.isNotEmpty) {
      phoneController.text = dialCode.isNotEmpty
          ? '$dialCode $savedPhone'
          : '+91 $savedPhone';
    } else {
      phoneController.text = '+91 9988776655';
    }

    final savedGender = utils.getGender();
    selectedGender.value = savedGender.isNotEmpty ? savedGender : 'Female';

    clearErrors();
  }

  void clearErrors() {
    nameError.value = '';
    emailError.value = '';
    phoneError.value = '';
    genderError.value = '';
  }

  void onNameChanged(String val) {
    if (nameError.value.isNotEmpty) {
      nameError.value = '';
    }
  }

  void onEmailChanged(String val) {
    if (emailError.value.isNotEmpty) {
      emailError.value = '';
    }
  }

  void onPhoneChanged(String val) {
    if (phoneError.value.isNotEmpty) {
      phoneError.value = '';
    }
  }

  void selectGender(String gender) {
    selectedGender.value = gender;
    if (genderError.value.isNotEmpty) {
      genderError.value = '';
    }
  }

  bool validate() {
    clearErrors();
    bool isValid = true;

    final name = nameController.text.trim();
    if (name.isEmpty) {
      nameError.value = 'please_enter_name'.tr;
      isValid = false;
    } else if (name.length < 2) {
      nameError.value = 'name_min_length'.tr;
      isValid = false;
    } else if (!RegExp(r"^[a-zA-Z\s]+$").hasMatch(name)) {
      nameError.value = 'name_letters_only'.tr;
      isValid = false;
    }

    final email = emailController.text.trim();
    if (email.isNotEmpty && !GetUtils.isEmail(email)) {
      emailError.value = 'please_enter_valid_email'.tr;
      isValid = false;
    }

    final phone = phoneController.text.trim();
    final digitsOnly = phone.replaceAll(RegExp(r'\D'), '');
    if (phone.isEmpty) {
      phoneError.value = 'please_enter_phone_number'.tr;
      isValid = false;
    } else if (digitsOnly.length < 10) {
      phoneError.value = 'please_enter_valid_10_phone'.tr;
      isValid = false;
    }

    final gender = selectedGender.value;
    if (gender.isEmpty) {
      genderError.value = 'please_select_gender'.tr;
      isValid = false;
    }

    return isValid;
  }

  void updateProfile() {
    if (!validate()) return;

    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final phone = phoneController.text.trim();
    final gender = selectedGender.value;

    String cleanPhone = phone;
    String dialCode = '+91';

    if (phone.startsWith('+')) {
      final parts = phone.split(' ');
      if (parts.length > 1) {
        dialCode = parts[0];
        cleanPhone = parts.sublist(1).join(' ').trim();
      } else if (phone.length > 3) {
        dialCode = phone.substring(0, 3);
        cleanPhone = phone.substring(3).trim();
      }
    }

    final utils = Utils();
    utils.saveProfile(
      name: name,
      gender: gender,
      email: email,
      phoneNo: cleanPhone,
      countryCode: dialCode,
    );

    FocusManager.instance.primaryFocus?.unfocus();

    Get.back();

    if (Get.isRegistered<ProfileController>()) {
      final pc = Get.find<ProfileController>();
      pc.name.value = name;
      pc.loadProfile();
    }

    if (Get.isRegistered<ManageAccountController>()) {
      final mc = Get.find<ManageAccountController>();
      mc.name.value = name;
      mc.phoneNo.value = cleanPhone;
    }

    AppSnackbar.success('profile_updated_successfully'.tr);
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.onClose();
  }
}
