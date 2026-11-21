import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../reusability/shared/app_snackbar.dart';
import '../../../../reusability/theme/app_colors.dart';
import '../controller/add_money_controller.dart';

void showAddCouponSheet(BuildContext context, AddMoneyController controller) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) => _AddCouponSheet(controller: controller),
  );
}

class _AddCouponSheet extends StatefulWidget {
  final AddMoneyController controller;

  const _AddCouponSheet({required this.controller});

  @override
  State<_AddCouponSheet> createState() => _AddCouponSheetState();
}

class _AddCouponSheetState extends State<_AddCouponSheet> {
  final _couponController = TextEditingController();
  final _errorMessage = ''.obs;
  final _isButtonActive = false.obs;

  static const Map<String, int> _validCoupons = {
    'SNABBIT50': 50,
    'WELCOME100': 100,
    'FIRST50': 50,
    'SAVE20': 20,
    'CASHBACK50': 50,
    'BONUS50': 50,
  };

  @override
  void dispose() {
    _couponController.dispose();
    super.dispose();
  }

  void _onApply() {
    final code = _couponController.text.trim().toUpperCase();
    if (code.isEmpty) return;

    if (_validCoupons.containsKey(code)) {
      final bonus = _validCoupons[code]!;
      widget.controller.applyCoupon(code, bonus);
      Navigator.of(context).pop();
      AppSnackbar.success('coupon_applied_success'.trParams({'code': code}));
    } else {
      _errorMessage.value = 'invalid_coupon_code'.tr;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      padding: EdgeInsets.fromLTRB(20, 24, 20, 24 + bottomInset),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text(
            'add_coupon'.tr,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF1E293B),
            ),
          ),

          const SizedBox(height: 20),

          // Coupon code input field
          Obx(() {
            final hasError = _errorMessage.value.isNotEmpty;
            return Container(
              height: 52,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(26),
                border: Border.all(
                  color: hasError
                      ? const Color(0xFFEF4444)
                      : AppColors.appPrimaryColor,
                  width: 1.5,
                ),
              ),
              child: Center(
                child: TextField(
                  controller: _couponController,
                  textCapitalization: TextCapitalization.characters,
                  autofocus: true,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF1E293B),
                  ),
                  onChanged: (val) {
                    if (_errorMessage.value.isNotEmpty) {
                      _errorMessage.value = '';
                    }
                    _isButtonActive.value = val.trim().isNotEmpty;
                  },
                  decoration: InputDecoration(
                    hintText: 'enter_coupon_code'.tr,
                    hintStyle: GoogleFonts.plusJakartaSans(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF94A3B8),
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 14,
                    ),
                    suffixIcon: Obx(
                      () => _isButtonActive.value
                          ? IconButton(
                              icon: const Icon(
                                Icons.close_rounded,
                                size: 18,
                                color: Color(0xFF94A3B8),
                              ),
                              onPressed: () {
                                _couponController.clear();
                                _isButtonActive.value = false;
                                _errorMessage.value = '';
                              },
                            )
                          : const SizedBox.shrink(),
                    ),
                  ),
                ),
              ),
            );
          }),

          // Error message below input field
          Obx(() {
            if (_errorMessage.value.isEmpty) return const SizedBox.shrink();
            return Padding(
              padding: const EdgeInsets.only(top: 8, left: 16),
              child: Text(
                _errorMessage.value,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFFEF4444),
                ),
              ),
            );
          }),

          const SizedBox(height: 20),

          // Add Coupon button
          Obx(() {
            final active = _isButtonActive.value;
            return SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: active ? _onApply : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: active
                      ? AppColors.appPrimaryColor
                      : const Color(0xFFEBECF0),
                  disabledBackgroundColor: const Color(0xFFEBECF0),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(
                  'add_coupon'.tr,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: active ? Colors.white : const Color(0xFF94A3B8),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
