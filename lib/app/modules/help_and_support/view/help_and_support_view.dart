import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controller/help_and_support_controller.dart';
import '../../../data/model/faq_model.dart';

class HelpAndSupportView extends GetView<HelpAndSupportController> {
  const HelpAndSupportView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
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
        titleSpacing: 0,
        title: Text(
          'help_support'.tr,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF1E293B),
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildRecentVisitsSection(context),
            _buildTopCard(
              iconWidget: const Icon(
                Icons.calendar_month_outlined,
                color: Color(0xFFFF1778),
                size: 22,
              ),
              title: 'other_visits'.tr,
              onTap: controller.onOtherVisits,
            ),
            const SizedBox(height: 12),
            _buildTopCard(
              iconWidget: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFFFF1778),
                    width: 1.5,
                  ),
                ),
                child: const Center(
                  child: Text(
                    '₹',
                    style: TextStyle(
                      color: Color(0xFFFF1778),
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              title: 'no_active_refunds'.tr,
              onTap: controller.onNoActiveRefunds,
            ),

            const SizedBox(height: 24),

            Text(
              'get_help_other_queries'.tr,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF18181B),
              ),
            ),
            const SizedBox(height: 12),

            InkWell(
              onTap: controller.onSearchTap,
              borderRadius: BorderRadius.circular(14),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFE2E8F0), width: 1),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.search,
                      color: Color(0xFF94A3B8),
                      size: 22,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'search'.tr,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 15,
                        color: const Color(0xFF94A3B8),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 18),

            _buildCategoryTabs(),

            const SizedBox(height: 16),

            _buildFaqList(),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  static String _formatAmount(dynamic val) {
    if (val == null) return '0';
    final n = num.tryParse(val.toString()) ?? 0;
    if (n == n.truncateToDouble()) {
      return n.toInt().toString();
    }
    return n.toStringAsFixed(1);
  }

  Widget _buildRecentVisitsSection(BuildContext context) {
    return Obx(() {
      final booking = controller.recentBooking.value;
      if (booking == null) return const SizedBox.shrink();

      final status = (booking['status'] ?? 'Cancelled').toString();
      final isCancelled =
          status.toLowerCase() == 'cancelled' || status.toLowerCase() == 'failed';
      final date = (booking['date'] ?? '').toString();
      final time =
          (booking['time'] ?? booking['slot'] ?? '').toString();
      final displayDateTime = date.isNotEmpty
          ? (time.isNotEmpty ? '$date, $time' : date)
          : time;
      final service = (booking['service'] ?? 'Single').toString();
      final duration =
          (booking['duration'] ?? booking['durationLabel'] ?? '').toString();
      final displayService =
          service.toLowerCase().contains('house') ? 'Single' : service;
      final displayDetails = duration.isNotEmpty
          ? '$displayService • $duration'
          : displayService;
      final amount = booking['amount'] ?? 0;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'recent_visits'.tr.isNotEmpty
                    ? 'recent_visits'.tr
                    : 'Recent visits',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF18181B),
                ),
              ),
              GestureDetector(
                onTap: controller.isLoadingVisits.value
                    ? null
                    : controller.loadRecentVisit,
                behavior: HitTestBehavior.opaque,
                child: Container(
                  width: 36,
                  height: 36,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 4,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: controller.isLoadingVisits.value
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Color(0xFF18181B),
                          ),
                        )
                      : const Icon(
                          Icons.sync_rounded,
                          size: 20,
                          color: Color(0xFF18181B),
                        ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFF1F5F9), width: 1.2),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.02),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: const BoxDecoration(
                    color: Color(0xFFFCF9F6),
                    borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              displayDateTime.isNotEmpty ? displayDateTime : 'Today',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF1E293B),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              displayDetails,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF64748B),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),

                      
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                         
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                isCancelled
                                    ? Icons.cancel_rounded
                                    : Icons.check_circle_rounded,
                                size: 14,
                                color: isCancelled
                                    ? const Color(0xFFD97706)
                                    : const Color(0xFF16A34A),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                isCancelled ? 'Cancelled' : 'Confirmed',
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: isCancelled
                                      ? const Color(0xFFD97706)
                                      : const Color(0xFF16A34A),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),

                          
                          GestureDetector(
                            onTap: () => controller.showPaymentDetails(
                              context,
                              booking,
                            ),
                            behavior: HitTestBehavior.opaque,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Total Paid: ',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xFF475569),
                                  ),
                                ),
                                Text(
                                  '₹${_formatAmount(amount)}',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xFF1E293B),
                                  ),
                                ),
                                const SizedBox(width: 2),
                                const Icon(
                                  Icons.chevron_right_rounded,
                                  size: 16,
                                  color: Color(0xFF64748B),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const Divider(height: 1, thickness: 1, color: Color(0xFFF1F5F9)),

                
                InkWell(
                  onTap: () => controller.onBookingDetails(context, booking),
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(16),
                  ),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'booking_details'.tr.isNotEmpty
                              ? 'booking_details'.tr
                              : 'Booking details',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF64748B),
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(
                          Icons.chevron_right_rounded,
                          size: 18,
                          color: Color(0xFF64748B),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
        ],
      );
    });
  }

  Widget _buildTopCard({
    required Widget iconWidget,
    required String title,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF1F5F9), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            child: Row(
              children: [
                iconWidget,
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    title,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF18181B),
                    ),
                  ),
                ),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: Color(0xFF94A3B8),
                  size: 22,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryTabs() {
    return Obx(() {
      final selected = controller.selectedCategory.value;
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          children: controller.categories.map((cat) {
            final isSelected = cat == selected;
            return GestureDetector(
              onTap: () => controller.selectCategory(cat),
              child: Container(
                margin: const EdgeInsets.only(right: 22),
                padding: const EdgeInsets.only(bottom: 6),
                decoration: BoxDecoration(
                  border: isSelected
                      ? const Border(
                          bottom: BorderSide(
                            color: Color(0xFFFF1778),
                            width: 2.5,
                          ),
                        )
                      : null,
                ),
                child: Text(
                  cat == 'Frequently Asked'
                      ? 'frequently_asked'.tr
                      : cat == 'Booking'
                      ? 'booking'.tr
                      : cat == 'Account'
                      ? 'account'.tr
                      : cat == 'Payments'
                      ? 'payments'.tr
                      : cat == 'Feedback'
                      ? 'feedback'.tr
                      : cat == 'Safety'
                      ? 'safety'.tr
                      : cat == 'Home Salon'
                      ? 'home_salon'.tr
                      : cat,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14.5,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: isSelected
                        ? const Color(0xFFFF1778)
                        : const Color(0xFF71717A),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      );
    });
  }

  Widget _buildFaqList() {
    return Obx(() {
      final cat = controller.selectedCategory.value;
      final items = controller.faqsForSelectedCategory;
      final isExpanded = controller.isViewMore(cat);
      final hasMoreThanFour = items.length > 4;

      final displayedItems = (hasMoreThanFour && !isExpanded)
          ? items.take(4).toList()
          : items;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final item in displayedItems) ...[
            _FaqCard(item: item, controller: controller),
            const SizedBox(height: 12),
          ],

          if (hasMoreThanFour) ...[
            const SizedBox(height: 4),
            InkWell(
              onTap: () => controller.toggleViewMore(cat),
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      isExpanded ? 'view_less'.tr : 'view_more'.tr,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFFFF1778),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      isExpanded
                          ? Icons.keyboard_arrow_up_rounded
                          : Icons.keyboard_arrow_down_rounded,
                      size: 20,
                      color: const Color(0xFFFF1778),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      );
    });
  }
}

class _FaqCard extends StatelessWidget {
  final FaqItem item;
  final HelpAndSupportController controller;

  const _FaqCard({required this.item, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isExpanded = controller.isFaqExpanded(item.id);

      return AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFF1F5F9), width: 1.2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.015),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => controller.toggleFaq(item.id),
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          item.question,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF18181B),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        isExpanded
                            ? Icons.keyboard_arrow_up_rounded
                            : Icons.keyboard_arrow_down_rounded,
                        color: const Color(0xFF71717A),
                        size: 22,
                      ),
                    ],
                  ),

                  if (isExpanded) ...[
                    const SizedBox(height: 12),
                    Text(
                      item.answer,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 14,
                        height: 1.5,
                        color: const Color(0xFF52525B),
                      ),
                    ),
                    if (item.actionButtonText != null) ...[
                      const SizedBox(height: 14),
                      GestureDetector(
                        onTap: () => controller.handleAction(item),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF0F5),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                item.actionButtonText!,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFFFF1778),
                                ),
                              ),
                              const SizedBox(width: 4),
                              const Icon(
                                Icons.chevron_right_rounded,
                                size: 16,
                                color: Color(0xFFFF1778),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ],
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
