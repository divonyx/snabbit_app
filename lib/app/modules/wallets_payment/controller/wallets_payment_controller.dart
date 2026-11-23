import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../reusability/services/notification_service.dart';
import '../../../../reusability/shared/app_snackbar.dart';
import '../../../../reusability/utils/utils.dart';
import '../../../routes/app_pages.dart';
import '../../dashboard/controller/dashboard_controller.dart';
import '../../my_bookings/controller/my_bookings_controller.dart';
import '../../profile/controller/profile_controller.dart';
import '../../wallet/controller/wallet_controller.dart';

class WalletsPaymentController extends GetxController {
  final toPayAmount = 500.obs;
  final appliedCoupon = Rxn<Map<String, dynamic>>();
  final selectedWallet = ''.obs;
  final isBooking = false.obs;
  final bookingData = Rxn<Map<String, dynamic>>();

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is Map) {
      if (args['amount'] != null) {
        toPayAmount.value = (num.tryParse(args['amount'].toString()) ?? 500).round();
      }
      if (args['coupon'] is Map) {
        appliedCoupon.value = Map<String, dynamic>.from(args['coupon']);
      }
      if (args['isBooking'] == true) {
        isBooking.value = true;
      }
      if (args['booking'] is Map) {
        bookingData.value = Map<String, dynamic>.from(args['booking']);
      }
    }
  }

  /// Formats amount e.g. 500 -> "500", 2000 -> "2,000"
  String get formattedAmount {
    final amount = toPayAmount.value;
    final str = amount.toString();
    if (str.length <= 3) return str;
    final last3 = str.substring(str.length - 3);
    final remaining = str.substring(0, str.length - 3);
    final regExp = RegExp(r'(\d+?)(?=(\d{2})+$)');
    final formattedRemaining = remaining.replaceAllMapped(
      regExp,
      (m) => '${m[1]},',
    );
    return '$formattedRemaining,$last3';
  }

  void selectWallet(String name) {
    if (selectedWallet.value == name) {
      selectedWallet.value = '';
    } else {
      selectedWallet.value = name;
    }
  }

  Future<void> linkAmazonAccount() async {
    final Uri url = Uri.parse('https://www.amazon.in/ap/signin');
    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      } else {
        AppSnackbar.error('Could not open Amazon sign-in');
      }
    } catch (e) {
      AppSnackbar.error('Error opening Amazon: $e');
    }
  }

  Future<void> processPayment(String walletName) async {
    Utils.showLoadingDialog();
    await Future.delayed(const Duration(milliseconds: 700));
    Utils.hideLoadingDialog();

    if (isBooking.value) {
      final bData = bookingData.value != null
          ? Map<String, dynamic>.from(bookingData.value!)
          : <String, dynamic>{};
      bData['status'] = 'Confirmed';
      bData['paymentMethod'] = walletName;
      Utils().addBooking(bData);

      if (Get.isRegistered<MyBookingsController>()) {
        Get.find<MyBookingsController>().loadBookings();
      }

      // Show native device notification
      NotificationService.showBookingConfirmedNotification(
        service: (bData['service'] ?? 'House Help').toString(),
        date: (bData['date'] ?? 'Today').toString(),
        time: (bData['time'] ?? '07:45 PM').toString(),
      );

      AppSnackbar.success('booking_confirmed_success'.tr);
      Get.offAllNamed(Routes.DASHBOARD);
      try {
        Get.find<DashboardController>().changeTab(1);
      } catch (_) {}
      return;
    }

    final amount = toPayAmount.value;
    final bonus = (appliedCoupon.value?['bonus'] as num?)?.toInt() ?? 0;

    Utils().addWalletTransaction(
      amount: amount,
      type: 'credit',
      title: 'money_added_to_wallet'.tr,
      method: walletName,
      bonus: bonus,
    );

    // Show native device notification
    NotificationService.showWalletNotification(
      amount: amount,
      type: 'credit',
    );

    // Sync with WalletController if open
    if (Get.isRegistered<WalletController>()) {
      Get.find<WalletController>().loadWallet();
    }
    // Sync with ProfileController if open
    if (Get.isRegistered<ProfileController>()) {
      Get.find<ProfileController>().loadProfile();
    }

    AppSnackbar.success(
      'money_added_success'.trParams({'amount': amount.toString()}),
    );

    // Pop back to Wallet screen
    Get.until((route) => route.settings.name == Routes.WALLET);
  }
}
