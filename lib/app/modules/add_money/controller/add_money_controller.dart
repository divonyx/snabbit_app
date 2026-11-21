import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../reusability/shared/app_snackbar.dart';
import '../../../../reusability/utils/utils.dart';
import '../../../routes/app_pages.dart';
import '../view/add_coupon_sheet.dart';

class AddMoneyController extends GetxController {
  static const List<int> presetAmounts = [200, 500, 1000, 2000];
  static const int popularAmount = 500;

  /// Default selected amount is 500 (POPULAR)
  final selectedAmount = 500.obs;
  final availableBalance = 0.obs;

  /// Applied coupon e.g. {'code': 'SNABBIT50', 'bonus': 50}
  final appliedCoupon = Rxn<Map<String, dynamic>>();

  @override
  void onInit() {
    super.onInit();
    availableBalance.value = Utils().getWalletBalance();
  }

  void selectAmount(int amount) {
    selectedAmount.value = amount;
  }

  void openCouponSheet(BuildContext context) {
    showAddCouponSheet(context, this);
  }

  void applyCoupon(String code, int bonus) {
    appliedCoupon.value = {
      'code': code.toUpperCase(),
      'bonus': bonus,
    };
  }

  void removeCoupon() {
    appliedCoupon.value = null;
    AppSnackbar.info('Coupon removed');
  }

  void onAddMoney() {
    Get.toNamed(
      Routes.PAYMENT_OPTIONS,
      arguments: {
        'amount': selectedAmount.value,
        'coupon': appliedCoupon.value,
      },
    );
  }
}
