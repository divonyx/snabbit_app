import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../../../../reusability/shared/app_snackbar.dart';
import '../../../../reusability/utils/utils.dart';
import '../../../routes/app_pages.dart';
import '../../dashboard/controller/dashboard_controller.dart';
import '../../home/controller/home_controller.dart';
import '../../home/view/favorite_view.dart';
import '../../edit_profile/view/edit_profile_view.dart';
import '../../logout/view/logout_bottom_sheet.dart';
import '../view/saved_address_sheet.dart';

class ProfileController extends GetxController {
  final name = 'Saloni'.obs;
  final walletBalance = 0.obs;
  final hasActiveOffers = false.obs;
  final appVersion = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadProfile();
    loadAppVersion();
  }

  void loadProfile() {
    final savedName = Utils().getName();
    if (savedName.isNotEmpty) {
      name.value = savedName;
    } else {
      name.value = 'Saloni';
    }

    final savedWallet = Utils().getBox('wallet_balance');
    if (savedWallet != null) {
      walletBalance.value = int.tryParse(savedWallet.toString()) ?? 0;
    } else {
      walletBalance.value = 0;
    }
  }

  Future<void> loadAppVersion() async {
    try {
      final info = await PackageInfo.fromPlatform();
      appVersion.value = info.version;
    } catch (_) {
      appVersion.value = '1.0.0';
    }
  }

  /// Opens the Edit Profile bottom sheet on pencil icon or avatar click
  void onEditProfile() {
    EditProfileView.show();
  }

  void onMyBookings() {
    if (Get.isRegistered<DashboardController>()) {
      Get.find<DashboardController>().changeTab(1);
    }
  }

  /// Opens Wallet screen
  Future<void> onWallet() async {
    await Get.toNamed(Routes.WALLET);
    loadProfile();
  }

  /// Opens Manage Experts screen
  void onManageExperts() {
    Get.to(() => const FavoriteView());
  }

  /// Opens Favorite Experts screen
  void onFavoriteExperts() {
    Get.to(() => const FavoriteView());
  }

  /// Opens All Offers / Claim Coupon screen
  void onOffers() {
    Get.toNamed(Routes.ALL_OFFERS);
  }

  /// Opens Help & Support screen
  void onHelp() {
    Get.toNamed(Routes.HELP_AND_SUPPORT);
  }

  /// Saved Addresses -> opens Saved Address bottom sheet
  void onSavedAddresses() {
    SavedAddressSheet.show();
  }

  /// Opens Manage Account screen
  void onManageAccount() {
    Get.toNamed(Routes.MANAGE_ACCOUNT);
  }

  /// Opens Refer & Earn screen
  void onReferAndEarn() {
    Get.toNamed(Routes.REFER_AND_EARN);
  }

  void onLogout() => LogoutBottomSheet.show();

  void soon() => AppSnackbar.info('coming_soon'.tr);
}
