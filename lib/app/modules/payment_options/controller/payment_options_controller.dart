import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../reusability/shared/app_snackbar.dart';
import '../../../../reusability/utils/utils.dart';
import '../../../routes/app_pages.dart';
import '../../dashboard/controller/dashboard_controller.dart';
import '../../my_bookings/controller/my_bookings_controller.dart';
import '../../profile/controller/profile_controller.dart';
import '../../wallet/controller/wallet_controller.dart';

class PaymentOptionsController extends GetxController {
  final toPayAmount = 500.0.obs;
  final appliedCoupon = Rxn<Map<String, dynamic>>();
  final isBooking = false.obs;
  final bookingData = Rxn<Map<String, dynamic>>();

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is Map) {
      if (args['amount'] != null) {
        toPayAmount.value = (num.tryParse(args['amount'].toString()) ?? 500).toDouble();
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

  /// Formats amount e.g. 500 -> "500", 2000 -> "2,000", 98.7 -> "98.7"
  String get formattedAmount {
    final amount = toPayAmount.value;
    if (amount == amount.truncateToDouble()) {
      final intVal = amount.toInt();
      final str = intVal.toString();
      if (str.length <= 3) return str;
      final last3 = str.substring(str.length - 3);
      final remaining = str.substring(0, str.length - 3);
      final regExp = RegExp(r'(\d+?)(?=(\d{2})+$)');
      final formattedRemaining = remaining.replaceAllMapped(
        regExp,
        (m) => '${m[1]},',
      );
      return '$formattedRemaining,$last3';
    } else {
      return amount.toStringAsFixed(1);
    }
  }

  Future<void> processPayment(String method) async {
    Utils.showLoadingDialog();
    await Future.delayed(const Duration(milliseconds: 700));
    Utils.hideLoadingDialog();

    // Booking payment flow
    if (isBooking.value) {
      final bData = bookingData.value != null
          ? Map<String, dynamic>.from(bookingData.value!)
          : <String, dynamic>{};
      bData['status'] = 'Confirmed';
      bData['paymentMethod'] = method;
      Utils().addBooking(bData);

      if (Get.isRegistered<MyBookingsController>()) {
        Get.find<MyBookingsController>().loadBookings();
      }

      AppSnackbar.success('booking_confirmed_success'.tr);
      Get.offAllNamed(Routes.DASHBOARD);
      try {
        Get.find<DashboardController>().changeTab(1);
      } catch (_) {}
      return;
    }

    // Wallet recharge flow
    final amount = toPayAmount.value.toInt();
    final bonus = (appliedCoupon.value?['bonus'] as num?)?.toInt() ?? 0;

    Utils().addWalletTransaction(
      amount: amount,
      type: 'credit',
      title: 'money_added_to_wallet'.tr,
      method: method,
      bonus: bonus,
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
    Get.until((route) => Get.currentRoute == Routes.WALLET);
  }
}
