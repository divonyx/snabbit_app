import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../reusability/utils/utils.dart';
import '../../../routes/app_pages.dart';

class ManageDataController extends GetxController {
  final textController = TextEditingController();
  final canConfirm = false.obs;

  @override
  void onInit() {
    super.onInit();
    textController.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    // Only enabled when user enters exact "Delete" word
    canConfirm.value = textController.text.trim() == 'Delete';
  }

  /// Confirms deletion of user data:
  /// Permanently removes packs, wallet balance, bookings, and all associated session/profile data.
  /// Then navigates to Splash screen -> Login screen.
  void onConfirmDelete() {
    if (!canConfirm.value) return;

    // Dismiss bottom sheet first
    Get.back();

    // Clear all associated data from local storage
    const keys = [
      'is_login',
      'token',
      'user_id',
      'name',
      'gender',
      'phone_no',
      'country_code',
      'email',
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
      'wallet_balance',
      'wallet',
      'bookings',
      'my_bookings',
      'active_booking',
      'packs',
      'user_packs',
      'starter_pack',
      'starter_pack_active',
      'coupons',
      'claim_coupon',
    ];

    final utils = Utils();
    for (final k in keys) {
      utils.removeBox(k);
    }
    utils.setLogin(false);

    // Reset input
    textController.clear();
    canConfirm.value = false;

    // Navigate to Splash screen -> then redirects to Login screen
    Get.offAllNamed(Routes.SPLASH);
  }

  /// Cancels and closes the bottom sheet, returning to Manage Account screen.
  void onCancel() {
    textController.clear();
    canConfirm.value = false;
    Get.back();
  }

  @override
  void onClose() {
    textController.removeListener(_onTextChanged);
    textController.dispose();
    super.onClose();
  }
}
