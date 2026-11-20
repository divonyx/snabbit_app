import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../reusability/shared/app_snackbar.dart';
import '../../../routes/app_pages.dart';
import '../../logout/view/logout_bottom_sheet.dart';
import '../../manage_data/view/manage_data_bottom_sheet.dart';
import '../controller/manage_account_controller.dart';

const _pageBg = Color(0xFFF8F9FA);

class ManageAccountView extends GetView<ManageAccountController> {
  const ManageAccountView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _pageBg,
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
          'manage_account'.tr,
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
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section 1: Actions
            _buildSectionTitle('actions'.tr),
            const SizedBox(height: 8),
            _buildActionsCard(context),

            const SizedBox(height: 24),

            // Section 2: Policies and Others
            _buildSectionTitle('policies_and_others'.tr),
            const SizedBox(height: 8),
            _buildPoliciesCard(context),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        title,
        style: GoogleFonts.plusJakartaSans(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: const Color(0xFF71717A),
        ),
      ),
    );
  }

  Widget _buildActionsCard(BuildContext context) {
    return _AccountCard(
      children: [
        _AccountRow(
          icon: Icons.logout_rounded,
          title: 'logout'.tr,
          onTap: () => LogoutBottomSheet.show(context),
        ),
      ],
    );
  }

  Widget _buildPoliciesCard(BuildContext context) {
    return _AccountCard(
      children: [
        _AccountRow(
          icon: Icons.description_outlined,
          title: 'terms_of_use'.tr,
          onTap: () => Get.toNamed(Routes.TERMS_OF_USE),
        ),
        const _AccountDivider(),
        _AccountRow(
          icon: Icons.shield_outlined,
          title: 'privacy_policy'.tr,
          onTap: () => Get.toNamed(Routes.PRIVACY_POLICY),
        ),
        const _AccountDivider(),
        _AccountRow(
          icon: Icons.receipt_long_outlined,
          title: 'refund_and_cancellation_policy'.tr,
          onTap: () => Get.toNamed(Routes.REFUND_POLICY),
        ),
        const _AccountDivider(),
        _AccountRow(
          icon: Icons.dns_outlined,
          title: 'manage_data'.tr,
          onTap: () => ManageDataBottomSheet.show(context),
        ),
      ],
    );
  }
}

class _AccountCard extends StatelessWidget {
  final List<Widget> children;

  const _AccountCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF1F5F9), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.025),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: children,
      ),
    );
  }
}

class _AccountRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _AccountRow({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          child: Row(
            children: [
              Icon(icon, size: 22, color: const Color(0xFF64748B)),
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
                size: 22,
                color: Color(0xFF94A3B8),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AccountDivider extends StatelessWidget {
  const _AccountDivider();

  @override
  Widget build(BuildContext context) {
    return const Divider(
      height: 1,
      thickness: 1,
      indent: 16,
      endIndent: 16,
      color: Color(0xFFF1F5F9),
    );
  }
}
