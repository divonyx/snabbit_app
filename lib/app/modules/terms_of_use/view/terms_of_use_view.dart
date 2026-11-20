import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controller/terms_of_use_controller.dart';
import '../model/terms_content_model.dart';

class TermsOfUseView extends GetView<TermsOfUseController> {
  const TermsOfUseView({super.key});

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
          'terms_of_use'.tr,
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

        final data = controller.termsData.value;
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
              const SizedBox(height: 24),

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
                const SizedBox(height: 18),
              ],

              // Sections
              for (final section in data.sections) ...[
                _buildSection(section),
              ],

              const SizedBox(height: 40),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildSection(TermsSection section) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Title: "1. SERVICES"
        Text(
          '${section.sectionNumber} ${section.title}',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF18181B),
          ),
        ),
        const SizedBox(height: 14),

        // Section Items
        for (final item in section.items) ...[
          _buildSectionItem(item),
          const SizedBox(height: 14),
        ],
      ],
    );
  }

  Widget _buildSectionItem(TermsSectionItem item) {
    return Padding(
      padding: const EdgeInsets.only(left: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${item.marker} ',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14.5,
                  height: 1.55,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF4B5563),
                ),
              ),
              Expanded(
                child: _buildItemContent(item),
              ),
            ],
          ),

          // Nested list items (e.g. for Housekeeping Services sub-list)
          if (item.nestedItems != null && item.nestedItems!.isNotEmpty) ...[
            const SizedBox(height: 12),
            for (final nested in item.nestedItems!) ...[
              _buildNestedItem(nested),
              const SizedBox(height: 12),
            ],
          ],
        ],
      ),
    );
  }

  Widget _buildNestedItem(TermsNestedItem nested) {
    return Padding(
      padding: const EdgeInsets.only(left: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${nested.marker} ',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14.5,
              height: 1.55,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF4B5563),
            ),
          ),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  if (nested.title != null)
                    TextSpan(
                      text: nested.title,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 14.5,
                        height: 1.55,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF4B5563),
                      ),
                    ),
                  TextSpan(
                    text: nested.description,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14.5,
                      height: 1.55,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF4B5563),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItemContent(TermsSectionItem item) {
    // If there is a bold highlight like help@snabbit.com
    if (item.boldHighlight != null && item.text.contains(item.boldHighlight!)) {
      final parts = item.text.split(item.boldHighlight!);
      return Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: parts[0],
              style: GoogleFonts.plusJakartaSans(
                fontSize: 14.5,
                height: 1.55,
                fontWeight: FontWeight.w400,
                color: const Color(0xFF4B5563),
              ),
            ),
            TextSpan(
              text: item.boldHighlight,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 14.5,
                height: 1.55,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF18181B),
              ),
            ),
            if (parts.length > 1)
              TextSpan(
                text: parts[1],
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14.5,
                  height: 1.55,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF4B5563),
                ),
              ),
          ],
        ),
      );
    }

    return Text(
      item.text,
      style: GoogleFonts.plusJakartaSans(
        fontSize: 14.5,
        height: 1.55,
        fontWeight: FontWeight.w400,
        color: const Color(0xFF4B5563),
      ),
    );
  }
}
