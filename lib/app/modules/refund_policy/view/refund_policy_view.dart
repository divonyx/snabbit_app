import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controller/refund_policy_controller.dart';
import '../../../data/model/refund_policy_model.dart';


class RefundPolicyView extends GetView<RefundPolicyController> {
  const RefundPolicyView({super.key});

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
        titleSpacing: 0,
        title: Text(
          'refund_and_cancellation_policy'.tr,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF1E293B),
          ),
        ),
        centerTitle: false,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final data = controller.policyData.value;
        if (data == null) {
          return const SizedBox.shrink();
        }

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Main Heading
              Text(
                data.heading,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF18181B),
                  letterSpacing: -0.4,
                ),
              ),
              const SizedBox(height: 8),

              // Last Updated Subtitle
              Text(
                '${'last_updated'.tr}: ${data.lastUpdated}',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF6B7280),
                ),
              ),
              const SizedBox(height: 20),

              // Notice text in uppercase
              Text(
                data.noticeText,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13.5,
                  height: 1.5,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF374151),
                ),
              ),
              const SizedBox(height: 18),

              // Intro Paragraphs
              for (final para in data.introParagraphs) ...[
                Text(
                  para,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14.5,
                    height: 1.55,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF4B5563),
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // Sections
              for (final section in data.sections) ...[
                const SizedBox(height: 10),
                Text(
                  section.title,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF18181B),
                  ),
                ),
                const SizedBox(height: 12),
                for (final item in section.items) ...[
                  Text(
                    item.itemNumber.isNotEmpty
                        ? '${item.itemNumber} ${item.text}'
                        : item.text,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14.5,
                      height: 1.55,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF4B5563),
                    ),
                  ),
                  const SizedBox(height: 14),
                ],
              ],

              // Footer notice
              if (data.footerNotice != null) ...[
                const SizedBox(height: 14),
                Text(
                  data.footerNotice!,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13.5,
                    height: 1.5,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF374151),
                  ),
                ),
              ],

              const SizedBox(height: 40),
            ],
          ),
        );
      }),
    );
  }
}
