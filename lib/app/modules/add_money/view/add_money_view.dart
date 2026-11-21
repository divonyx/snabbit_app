import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../reusability/theme/app_colors.dart';
import '../controller/add_money_controller.dart';

class AddMoneyView extends GetView<AddMoneyController> {
  const AddMoneyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Color(0xFF1E293B),
            size: 24,
          ),
          onPressed: () => Get.back(),
        ),
        centerTitle: true,
        title: Column(
          children: [
            Text(
              'add_money'.tr,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 2),
            Obx(
              () => Text(
                '${'available_balance'.tr} : ₹${controller.availableBalance.value}',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF94A3B8),
                ),
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 48),

              // Large selected amount display (₹500)
              Obx(
                () => Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        '₹',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 34,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF1E293B),
                        ),
                      ),
                    ),
                    Text(
                      '${controller.selectedAmount.value}',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 58,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF1E293B),
                        letterSpacing: -1,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 36),

              // Preset amounts row (₹200, ₹500 [POPULAR], ₹1000, ₹2000)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: AddMoneyController.presetAmounts.map((amount) {
                  final isPopular = amount == AddMoneyController.popularAmount;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: _AmountChip(
                      amount: amount,
                      isPopular: isPopular,
                      controller: controller,
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 28),

              // Have a coupon code? link or Applied coupon badge
              Obx(() {
                final coupon = controller.appliedCoupon.value;
                if (coupon != null) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFDCFCE7),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFF86EFAC)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.check_circle_rounded,
                          color: Color(0xFF16A34A),
                          size: 16,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${coupon['code']} applied (+₹${coupon['bonus']} Bonus)',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF16A34A),
                          ),
                        ),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: controller.removeCoupon,
                          child: const Icon(
                            Icons.close_rounded,
                            color: Color(0xFF16A34A),
                            size: 16,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return GestureDetector(
                  onTap: () => controller.openCouponSheet(context),
                  child: Text(
                    'have_a_coupon_code'.tr,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF1E293B),
                      decoration: TextDecoration.underline,
                    ),
                  ),
                );
              }),

              const Spacer(),

              // Add money button at bottom
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: controller.onAddMoney,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.appPrimaryColor,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    'add_money'.tr,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _AmountChip extends StatelessWidget {
  final int amount;
  final bool isPopular;
  final AddMoneyController controller;

  const _AmountChip({
    required this.amount,
    required this.isPopular,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isSelected = controller.selectedAmount.value == amount;

      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // POPULAR tag above ₹500
          SizedBox(
            height: 16,
            child: isPopular
                ? Text(
                    'popular'.tr,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF16A34A),
                      letterSpacing: 0.3,
                    ),
                  )
                : const SizedBox.shrink(),
          ),
          const SizedBox(height: 3),
          GestureDetector(
            onTap: () => controller.selectAmount(amount),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 76,
              height: 48,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected
                      ? AppColors.appPrimaryColor
                      : const Color(0xFFE2E8F0),
                  width: isSelected ? 2.0 : 1.0,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.02),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                '₹$amount',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1E293B),
                ),
              ),
            ),
          ),
        ],
      );
    });
  }
}
