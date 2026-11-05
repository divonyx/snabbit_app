import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../reusability/theme/app_colors.dart';
import '../../../../reusability/theme/app_textstyle.dart';
import '../controller/profile_controller.dart';

const _pageBg = Color(0xFFFAFAFA);

/// Profile tab (lives inside DashboardView, no Scaffold of its own).
class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: _pageBg,
      child: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 140),
          child: Column(
            children: [
              const _Avatar(),
              const SizedBox(height: 22),
              GestureDetector(
                onTap: controller.onEditProfile,
                behavior: HitTestBehavior.opaque,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Obx(
                        () => Text(
                          controller.name.value,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyle.size28BoldAppBlackText.copyWith(
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Icon(
                      Icons.chevron_right_rounded,
                      color: AppColors.iconGrey,
                      size: 26,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 36),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: _QuickCard(
                        icon: Icons.event_note_rounded,
                        title: 'my_bookings'.tr,
                        subtitle: 'view_all_bookings'.tr,
                        onTap: controller.onMyBookings,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Obx(
                        () => _QuickCard(
                          icon: Icons.account_balance_wallet_rounded,
                          title: 'my_wallet'.tr,
                          subtitle: '₹${controller.walletBalance.value}',
                          onTap: controller.onWallet,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: Obx(
                        () => _QuickCard(
                          icon: Icons.local_offer_rounded,
                          title: 'all_offers'.tr,
                          subtitle:
                              (controller.hasActiveOffers.value
                                      ? 'view_offers'
                                      : 'no_active_offers')
                                  .tr,
                          onTap: controller.onOffers,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: _QuickCard(
                        icon: Icons.help_rounded,
                        title: 'help_support'.tr,
                        subtitle: 'get_quick_help'.tr,
                        onTap: controller.onHelp,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 44),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'manage_account'.tr,
                  style: AppTextStyle.size18MediumAppBlackText.copyWith(
                    color: AppColors.textMuted,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  children: [
                    _ListRow(
                      icon: Icons.add_home_work_outlined,
                      title: 'saved_addresses'.tr,
                      onTap: controller.onSavedAddresses,
                    ),
                    const Divider(height: 1, color: Color(0xFFF0F0F0)),
                    _ListRow(
                      icon: Icons.manage_accounts_outlined,
                      title: 'manage_account'.tr,
                      onTap: controller.onManageAccount,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 46),
              Text(
                '${'app_version'.tr} ${ProfileController.appVersion}',
                style: AppTextStyle.size16MediumAppBlackText.copyWith(
                  color: AppColors.textLight,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 18),
              // Not in the design; kept so the login flow can be re-tested.
              TextButton(
                onPressed: controller.onLogout,
                child: Text(
                  'logout'.tr,
                  style: AppTextStyle.size16MediumAppBlackText.copyWith(
                    color: AppColors.appPrimaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 104,
      height: 104,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFFEAEAEA), width: 3),
      ),
      child: ShaderMask(
        shaderCallback: (r) => const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF8C8C8C), Color(0xFF3A3A3A)],
        ).createShader(r),
        child: const Icon(Icons.person_rounded, size: 56, color: Colors.white),
      ),
    );
  }
}

class _IconBubble extends StatelessWidget {
  final IconData icon;
  final double size;

  const _IconBubble({required this.icon, this.size = 44});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: AppColors.appPrimarySoft,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: size * 0.48, color: AppColors.pinGradientEnd),
    );
  }
}

class _QuickCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _QuickCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 118),
        padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            _IconBubble(icon: icon),
            const SizedBox(height: 14),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    title,
                    maxLines: 1,
                    style: AppTextStyle.size18MediumAppBlackText.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyle.size14RegularAppBlackText.copyWith(
                          color: AppColors.textMuted,
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.chevron_right_rounded,
                      size: 20,
                      color: AppColors.iconGrey,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ListRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _ListRow({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Row(
          children: [
            Icon(icon, size: 28, color: AppColors.iconGrey),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: AppTextStyle.size18MediumAppBlackText.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              size: 22,
              color: AppColors.iconGrey,
            ),
          ],
        ),
      ),
    );
  }
}
