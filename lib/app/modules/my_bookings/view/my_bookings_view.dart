import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../reusability/theme/app_colors.dart';
import '../../../../reusability/theme/app_textstyle.dart';
import '../controller/my_bookings_controller.dart';

/// My Bookings tab (lives inside DashboardView, no Scaffold of its own).
class MyBookingsView extends GetView<MyBookingsController> {
  const MyBookingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFFAFAFA),
      child: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Text(
                'my_bookings'.tr,
                style: AppTextStyle.size28BoldAppBlackText.copyWith(
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Obx(() {
              if (controller.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(
                    color: AppColors.appPrimaryColor,
                  ),
                );
              }
              if (controller.bookings.isEmpty) {
                return _EmptyBookings(onBookNow: controller.onBookNow);
              }
              // TODO: build bookings list here.
              return const SizedBox.shrink();
            }),
          ],
        ),
      ),
    );
  }
}

class _EmptyBookings extends StatelessWidget {
  final VoidCallback onBookNow;

  const _EmptyBookings({required this.onBookNow});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        // lift slightly so it sits centred above the floating navbar
        padding: const EdgeInsets.only(bottom: 90),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/images/no_bookings.png',
              width: 150,
              height: 130,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => const Icon(
                Icons.event_busy_rounded,
                size: 90,
                color: AppColors.appPrimaryColor,
              ),
            ),
            const SizedBox(height: 22),
            Text(
              'no_bookings_yet'.tr,
              textAlign: TextAlign.center,
              style: AppTextStyle.size22MediumAppBlackText.copyWith(
                fontSize: 23,
                fontWeight: FontWeight.w500,
                height: 1.25,
              ),
            ),
            const SizedBox(height: 22),
            GestureDetector(
              onTap: onBookNow,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 38,
                  vertical: 18,
                ),
                decoration: BoxDecoration(
                  color: AppColors.appPrimaryColor,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  'book_now'.tr,
                  style: AppTextStyle.size16SemiBoldWhiteText.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
