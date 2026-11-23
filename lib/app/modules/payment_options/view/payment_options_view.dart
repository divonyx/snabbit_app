import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../reusability/theme/app_colors.dart';
import '../../../../reusability/utils/utils.dart';
import '../../../routes/app_pages.dart';
import '../../my_bookings/controller/my_bookings_controller.dart';
import '../../wallet/controller/wallet_controller.dart';
import '../controller/payment_options_controller.dart';
import 'add_card_sheet.dart';
import 'payment_status_sheets.dart';

class PaymentOptionsView extends GetView<PaymentOptionsController> {
  const PaymentOptionsView({super.key});

  void _handleBack(BuildContext context) {
    showExitPaymentSheet(
      context,
      onExit: () {
        if (controller.isBooking.value) {
          final bData = controller.bookingData.value != null
              ? Map<String, dynamic>.from(controller.bookingData.value!)
              : (Utils().getBox('active_booking_draft') is Map
                  ? Map<String, dynamic>.from(Utils().getBox('active_booking_draft'))
                  : <String, dynamic>{});
          bData['status'] = 'Cancelled';
          bData['paymentMethod'] = 'Cancelled';
          Utils().addBooking(bData);

          if (Get.isRegistered<MyBookingsController>()) {
            Get.find<MyBookingsController>().loadBookings();
          }

          Get.offNamed(Routes.BOOKING_FAILED, arguments: bData);
          return;
        }

        final amount = controller.toPayAmount.value.toInt();

        Utils().addWalletTransaction(
          amount: amount,
          type: 'credit',
          title: 'wallet_recharge_failed'.tr,
          method: 'Cancelled',
          status: 'Failed',
        );

        if (Get.isRegistered<WalletController>()) {
          Get.find<WalletController>().loadWallet();
        }

        Get.back();

        WidgetsBinding.instance.addPostFrameCallback((_) {
          final navContext = Get.key.currentContext ?? Get.context;
          if (navContext != null) {
            showPaymentFailedSheet(navContext, onRetry: () {});
          }
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (didPop) return;
          _handleBack(context);
        },
        child: Scaffold(
          backgroundColor: const Color(0xFFF8F9FA),
          appBar: AppBar(
            backgroundColor: AppColors.appPrimaryColor,
            elevation: 0,
            centerTitle: false,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
              onPressed: () => _handleBack(context),
            ),
            titleSpacing: 0,
            title: Obx(
              () => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'payment_options'.tr,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${'to_pay'.tr} ₹${controller.formattedAmount}',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Colors.white.withOpacity(0.95),
                    ),
                  ),
                ],
              ),
            ),
          ),
          body: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            children: [
              // Section 1: Credit & Debit Cards
              Text(
                'credit_debit_cards'.tr,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF1E293B),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFF1F5F9)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.02),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: _PaymentOptionRow(
                  icon: Icons.credit_card_rounded,
                  title: 'add_new_card'.tr,
                  onTap: () => showAddCardSheet(context, controller),
                ),
              ),

              const SizedBox(height: 24),

              // Section 2: Other options
              Text(
                'other_options'.tr,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF1E293B),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFF1F5F9)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.02),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    _PaymentOptionRow(
                      icon: Icons.account_balance_wallet_rounded,
                      title: 'wallet'.tr,
                      onTap: () => Get.toNamed(
                        Routes.WALLETS_PAYMENT,
                        arguments: {
                          'amount': controller.toPayAmount.value,
                          'coupon': controller.appliedCoupon.value,
                          'isBooking': controller.isBooking.value,
                          'booking': controller.bookingData.value,
                        },
                      ),
                    ),
                    const Divider(
                      height: 1,
                      thickness: 1,
                      color: Color(0xFFF1F5F9),
                      indent: 68,
                    ),
                    _PaymentOptionRow(
                      icon: Icons.currency_rupee_rounded,
                      title: 'pay_later'.tr,
                      onTap: () => Get.toNamed(
                        Routes.PAY_LATER,
                        arguments: {
                          'amount': controller.toPayAmount.value,
                          'coupon': controller.appliedCoupon.value,
                          'isBooking': controller.isBooking.value,
                          'booking': controller.bookingData.value,
                        },
                      ),
                    ),
                    const Divider(
                      height: 1,
                      thickness: 1,
                      color: Color(0xFFF1F5F9),
                      indent: 68,
                    ),
                    _PaymentOptionRow(
                      icon: Icons.account_balance_rounded,
                      title: 'net_banking'.tr,
                      onTap: () => Get.toNamed(
                        Routes.NET_BANKING,
                        arguments: {
                          'amount': controller.toPayAmount.value,
                          'coupon': controller.appliedCoupon.value,
                          'isBooking': controller.isBooking.value,
                          'booking': controller.bookingData.value,
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PaymentOptionRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _PaymentOptionRow({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: const BoxDecoration(
                color: Color(0xFFFFDCE8),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(icon, size: 20, color: AppColors.appPrimaryColor),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1E293B),
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              size: 22,
              color: Color(0xFF94A3B8),
            ),
          ],
        ),
      ),
    );
  }
}
