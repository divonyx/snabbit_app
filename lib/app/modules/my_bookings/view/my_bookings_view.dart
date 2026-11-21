import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../reusability/theme/app_colors.dart';
import '../../../../reusability/theme/app_textstyle.dart';
import '../../../../reusability/widgets/helper_avatar.dart';
import '../../../routes/app_pages.dart';
import '../controller/my_bookings_controller.dart';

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
            Positioned.fill(
              child: Obx(() {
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
                return _BookingsList(controller: controller);
              }),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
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
                    final show = controller.showNotAvailableBanner.value;
                    return AnimatedCrossFade(
                      duration: const Duration(milliseconds: 250),
                      crossFadeState: show
                          ? CrossFadeState.showFirst
                          : CrossFadeState.showSecond,
                      firstChild: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
                        child: GestureDetector(
                          onTap: controller.hideBanner,
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 13,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFE8D6),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'service_not_available_at_address'.tr,
                              textAlign: TextAlign.center,
                              style: AppTextStyle.size14MediumAppBlackText
                                  .copyWith(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xFF262626),
                                    height: 1.25,
                                  ),
                            ),
                          ),
                        ),
                      ),
                      secondChild: const SizedBox(
                        width: double.infinity,
                        height: 0,
                      ),
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BookingsList extends StatelessWidget {
  final MyBookingsController controller;

  const _BookingsList({required this.controller});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 78, 20, 100),
      itemCount: controller.bookings.length,
      itemBuilder: (context, index) {
        final booking = controller.bookings[index];
        return _BookingCard(booking: booking);
      },
    );
  }
}

class _BookingCard extends StatelessWidget {
  final Map<String, dynamic> booking;

  const _BookingCard({required this.booking});

  void _showConfirmedBookingSheet(
    BuildContext context,
    Map<String, dynamic> b,
  ) {
    final date = b['date'] ?? 'Today';
    final time = b['time'] ?? '07:45 PM';
    final dur = b['duration'] ?? '60 min';
    final amount = b['amount'] ?? '98.7';

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.check_circle_rounded,
                  color: Color(0xFF16A34A),
                  size: 28,
                ),
                const SizedBox(width: 10),
                Text(
                  'Booking Confirmed',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF1E1E1E),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'House Help • $dur visit',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1E1E1E),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Scheduled for $date at $time',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 13.5,
                color: const Color(0xFF64748B),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Amount Paid: ₹$amount',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1E1E1E),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(ctx),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.appPrimaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Close',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final status = (booking['status'] ?? 'Cancelled').toString();
    final isCancelled =
        status.toLowerCase() == 'cancelled' || status.toLowerCase() == 'failed';
    final date = (booking['date'] ?? 'Today').toString();
    final time = (booking['time'] ?? '07:45 PM').toString();
    final duration = (booking['duration'] ?? '60 min').toString();
    final visits = (booking['visits'] ?? '1 visit').toString();
    final service = (booking['service'] ?? 'House Help').toString();

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFF1F5F9)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () {
            if (isCancelled) {
              Get.toNamed(Routes.BOOKING_FAILED, arguments: booking);
            } else {
              _showConfirmedBookingSheet(context, booking);
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const HelperAvatar(size: 52, showClockBadge: true),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$date, $time',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF1E1E1E),
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '$duration x $visits',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF71717A),
                        ),
                      ),
                      const SizedBox(height: 1),
                      Text(
                        service,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF71717A),
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      isCancelled ? 'Cancelled' : 'Confirmed',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: isCancelled
                            ? const Color(0xFFDC2626)
                            : const Color(0xFF16A34A),
                      ),
                    ),
                    const SizedBox(width: 2),
                    Icon(
                      Icons.chevron_right_rounded,
                      size: 20,
                      color: isCancelled
                          ? const Color(0xFFDC2626)
                          : const Color(0xFF16A34A),
                    ),
                  ],
                ),
              ],
            ),
          ),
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
