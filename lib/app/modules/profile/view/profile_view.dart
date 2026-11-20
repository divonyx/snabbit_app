import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controller/profile_controller.dart';

const _pageBg = Color(0xFFF8F9FA);

/// Profile tab (lives inside DashboardView as the 3rd tab).
class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: _pageBg,
      child: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top Bar: Help button on top right
              _buildTopBar(),

              const SizedBox(height: 12),

              // Centered Avatar & Name
              _buildHeaderSection(),

              const SizedBox(height: 28),

              // Card 1: My Bookings, Wallet & Manage Experts
              _buildFirstCard(),

              // const SizedBox(height: 14),

              // Standalone Card: Favorite Experts
              // _buildFavoriteExpertsCard(),
              const SizedBox(height: 22),

              // Section: Account Preferences
              _buildSectionTitle('account_preferences'.tr),
              const SizedBox(height: 8),
              _buildAccountPreferencesCard(),

              const SizedBox(height: 22),

              // Section: Others
              _buildSectionTitle('others'.tr),
              const SizedBox(height: 8),
              _buildOthersCard(),

              const SizedBox(height: 36),

              // Footer: App version 5.5.1
              _buildAppVersionFooter(),
            ],
          ),
        ),
      ),
    );
  }

  /// Top Bar with "Help" button on the right
  Widget _buildTopBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        InkWell(
          onTap: controller.onHelp,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.headset_mic_outlined,
                  size: 20,
                  color: Color(0xFF52525B),
                ),
                const SizedBox(width: 6),
                Text(
                  'help'.tr,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF52525B),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  /// Centered round Avatar and User Name with Edit Icon
  Widget _buildHeaderSection() {
    return Center(
      child: Column(
        children: [
          GestureDetector(
            onTap: controller.onEditProfile,
            behavior: HitTestBehavior.opaque,
            child: Container(
              width: 86,
              height: 86,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFE2E8F0), width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: const Icon(
                Icons.person_rounded,
                size: 48,
                color: Color(0xFF71717A),
              ),
            ),
          ),
          const SizedBox(height: 14),
          GestureDetector(
            onTap: controller.onEditProfile,
            behavior: HitTestBehavior.opaque,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Obx(
                  () => Text(
                    controller.name.value.isEmpty
                        ? 'Saloni'
                        : controller.name.value,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF18181B),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.edit_outlined,
                  size: 18,
                  color: Color(0xFF27272A),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// First Card: My Bookings, Wallet & Manage Experts
  Widget _buildFirstCard() {
    return _SettingsCard(
      children: [
        _SettingsRow(
          icon: Icons.calendar_today_outlined,
          title: 'my_bookings'.tr,
          onTap: controller.onMyBookings,
        ),
        const _RowDivider(),
        _SettingsRow(
          icon: Icons.account_balance_wallet_outlined,
          title: 'wallet'.tr,
          trailing: Obx(
            () => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '₹${controller.walletBalance.value}',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF64748B),
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(
                  Icons.chevron_right_rounded,
                  size: 22,
                  color: Color(0xFF94A3B8),
                ),
              ],
            ),
          ),
          onTap: controller.onWallet,
        ),
        // const _RowDivider(),
        // _SettingsRow(
        //   leading: SizedBox(
        //     width: 24,
        //     height: 24,
        //     child: Stack(
        //       clipBehavior: Clip.none,
        //       children: const [
        //         Positioned(
        //           left: 3,
        //           top: 0,
        //           child: Icon(
        //             Icons.person_outline_rounded,
        //             size: 22,
        //             color: Color(0xFF64748B),
        //           ),
        //         ),
        //         Positioned(
        //           left: 0,
        //           bottom: 0,
        //           child: Icon(
        //             Icons.star_border_rounded,
        //             size: 13,
        //             color: Color(0xFF64748B),
        //           ),
        //         ),
        //       ],
        //     ),
        //   ),
        //   title: 'manage_experts'.tr,
        //   onTap: controller.onManageExperts,
        // ),
      ],
    );
  }

  // /// Standalone card: Favorite Experts with golden "fav" badge
  // Widget _buildFavoriteExpertsCard() {
  //   return Container(
  //     decoration: BoxDecoration(
  //       color: const Color(0xFFFFFDF7),
  //       borderRadius: BorderRadius.circular(16),
  //       border: Border.all(
  //         color: const Color(0xFFFDE8C4).withOpacity(0.7),
  //         width: 1.2,
  //       ),
  //       gradient: const LinearGradient(
  //         begin: Alignment.topLeft,
  //         end: Alignment.bottomRight,
  //         colors: [
  //           Color(0xFFFFFDF8),
  //           Color(0xFFFFF8EC),
  //           Color(0xFFFFF3DE),
  //         ],
  //       ),
  //       boxShadow: [
  //         BoxShadow(
  //           color: const Color(0xFFEADBBE).withOpacity(0.2),
  //           blurRadius: 8,
  //           offset: const Offset(0, 2),
  //         ),
  //       ],
  //     ),
  //     child: Material(
  //       color: Colors.transparent,
  //       child: InkWell(
  //         onTap: controller.onFavoriteExperts,
  //         borderRadius: BorderRadius.circular(16),
  //         child: Padding(
  //           padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
  //           child: Row(
  //             children: [
  //               // Golden "fav" pill badge
  //               Container(
  //                 padding: const EdgeInsets.symmetric(
  //                   horizontal: 11,
  //                   vertical: 4.5,
  //                 ),
  //                 decoration: BoxDecoration(
  //                   borderRadius: BorderRadius.circular(14),
  //                   border: Border.all(
  //                     color: const Color(0xFFD4A352),
  //                     width: 1.3,
  //                   ),
  //                   gradient: const LinearGradient(
  //                     begin: Alignment.topCenter,
  //                     end: Alignment.bottomCenter,
  //                     colors: [
  //                       Color(0xFFFFF6DF),
  //                       Color(0xFFFFE6A8),
  //                     ],
  //                   ),
  //                   boxShadow: [
  //                     BoxShadow(
  //                       color: const Color(0xFFD4A352).withOpacity(0.18),
  //                       blurRadius: 4,
  //                       offset: const Offset(0, 1.5),
  //                     ),
  //                   ],
  //                 ),
  //                 child: Text(
  //                   'fav'.tr,
  //                   style: GoogleFonts.plusJakartaSans(
  //                     fontSize: 13,
  //                     fontWeight: FontWeight.w800,
  //                     fontStyle: FontStyle.italic,
  //                     color: const Color(0xFF996515),
  //                     letterSpacing: 0.4,
  //                   ),
  //                 ),
  //               ),
  //               const SizedBox(width: 14),
  //               // Title & Subtitle
  //               Expanded(
  //                 child: Column(
  //                   crossAxisAlignment: CrossAxisAlignment.start,
  //                   mainAxisSize: MainAxisSize.min,
  //                   children: [
  //                     Text(
  //                       'favorite_experts'.tr,
  //                       style: GoogleFonts.plusJakartaSans(
  //                         fontSize: 15,
  //                         fontWeight: FontWeight.w700,
  //                         color: const Color(0xFF18181B),
  //                       ),
  //                     ),
  //                     const SizedBox(height: 3),
  //                     Text(
  //                       'add_2_experts'.tr,
  //                       style: GoogleFonts.plusJakartaSans(
  //                         fontSize: 13,
  //                         fontWeight: FontWeight.w400,
  //                         color: const Color(0xFF8A8A8A),
  //                       ),
  //                     ),
  //                   ],
  //                 ),
  //               ),
  //               const Icon(
  //                 Icons.chevron_right_rounded,
  //                 size: 22,
  //                 color: Color(0xFF94A3B8),
  //               ),
  //             ],
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  // }

  /// Second Card: Account Preferences (Saved Addresses, Claim coupon, Manage Account)
  Widget _buildAccountPreferencesCard() {
    return _SettingsCard(
      children: [
        _SettingsRow(
          icon: Icons.location_on_outlined,
          title: 'saved_addresses'.tr,
          onTap: controller.onSavedAddresses,
        ),
        const _RowDivider(),
        _SettingsRow(
          icon: Icons.confirmation_number_outlined,
          title: 'claim_coupon'.tr,
          onTap: controller.onOffers,
        ),
        const _RowDivider(),
        _SettingsRow(
          icon: Icons.manage_accounts_outlined,
          title: 'manage_account'.tr,
          onTap: controller.onManageAccount,
        ),
      ],
    );
  }

  /// Third Card: Others (Refer & Earn)
  Widget _buildOthersCard() {
    return _SettingsCard(
      children: [
        _SettingsRow(
          icon: Icons.card_giftcard_outlined,
          title: 'refer_and_earn'.tr,
          onTap: controller.onReferAndEarn,
        ),
      ],
    );
  }

  /// Section Header Title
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

  /// Footer: Dynamic App version
  Widget _buildAppVersionFooter() {
    return Center(
      child: Obx(
        () => Text(
          controller.appVersion.value.isEmpty
              ? ''
              : '${'app_version'.tr} ${controller.appVersion.value}',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 12.5,
            fontWeight: FontWeight.w400,
            color: const Color(0xFF94A3B8),
          ),
        ),
      ),
    );
  }
}

/// Common Card container for group items
class _SettingsCard extends StatelessWidget {
  final List<Widget> children;

  const _SettingsCard({required this.children});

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
      child: Column(mainAxisSize: MainAxisSize.min, children: children),
    );
  }
}

/// Row item inside cards
class _SettingsRow extends StatelessWidget {
  final IconData? icon;
  final Widget? leading;
  final String title;
  final Widget? trailing;
  final VoidCallback onTap;

  const _SettingsRow({
    this.icon,
    this.leading,
    required this.title,
    this.trailing,
    required this.onTap,
  }) : assert(icon != null || leading != null);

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
              leading ?? Icon(icon!, size: 22, color: const Color(0xFF64748B)),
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
              trailing ??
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

/// Thin divider between rows inside a card
class _RowDivider extends StatelessWidget {
  const _RowDivider();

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
