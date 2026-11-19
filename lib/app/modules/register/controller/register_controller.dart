import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../reusability/shared/app_snackbar.dart';
import '../../../../reusability/utils/utils.dart';
import '../../../routes/app_pages.dart';

class RegisterController extends GetxController {
  /// Stored values (English). Labels are translated in the view.
  static const List<String> genders = ['Male', 'Female', 'Other'];

  final nameController = TextEditingController();
  final nameFocus = FocusNode();

  final name = ''.obs;
  final gender = ''.obs;
  final nameError = ''.obs;
  final genderError = ''.obs;
  final isFocused = false.obs;
  final isLoading = false.obs;

  /// Gender chips appear once the user starts typing a name.
  bool get showGender => name.value.trim().isNotEmpty || genderError.value.isNotEmpty;

  bool get isValid => name.value.trim().length >= 2 && gender.value.isNotEmpty;

  @override
  void onInit() {
    super.onInit();
    nameFocus.addListener(() => isFocused.value = nameFocus.hasFocus);
  }

  void onNameChanged(String value) {
    name.value = value;
    if (nameError.value.isNotEmpty) {
      nameError.value = '';
    }
  }

  void clearName() {
    nameController.clear();
    name.value = '';
    nameError.value = '';
  }

  void selectGender(String value) {
    FocusManager.instance.primaryFocus?.unfocus();
    gender.value = value;
    if (genderError.value.isNotEmpty) {
      genderError.value = '';
    }
  }

  bool validate() {
    final trimmedName = name.value.trim();

    if (trimmedName.isEmpty) {
      nameError.value = 'Please enter your name';
      nameFocus.requestFocus();
      return false;
    } else if (trimmedName.length < 2) {
      nameError.value = 'Name must be at least 2 characters';
      nameFocus.requestFocus();
      return false;
    } else if (!RegExp(r"^[a-zA-Z\s]+$").hasMatch(trimmedName)) {
      nameError.value = 'Name should only contain letters';
      nameFocus.requestFocus();
      return false;
    } else {
      nameError.value = '';
    }

    if (gender.value.isEmpty) {
      genderError.value = 'Please select your gender';
      return false;
    } else {
      genderError.value = '';
    }

    return true;
  }

  Future<void> onContinue() async {
    if (!validate() || isLoading.value) return;
    FocusManager.instance.primaryFocus?.unfocus();
    isLoading.value = true;

    try {
      // TODO: call register-profile API here.
      await Future.delayed(const Duration(milliseconds: 500));

      Utils().saveProfile(name: name.value.trim(), gender: gender.value);

      isLoading.value = false;
      Get.offNamed(Routes.REGISTER_SUCCESS);
    } catch (_) {
      isLoading.value = false;
      AppSnackbar.error('something_went_wrong'.tr);
    }
  }

  /// OTP screen was removed from the stack, so "back" goes to login.
  void onBack() => Get.offAllNamed(Routes.LOGIN);

  @override
  void onClose() {
    nameController.dispose();
    nameFocus.dispose();
    super.onClose();
  }
}
