import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:get/get.dart';
import '../../../../reusability/shared/app_button.dart';
import '../../../../reusability/theme/app_colors.dart';
import '../../../../reusability/theme/app_textstyle.dart';
import '../controller/refer_and_earn_controller.dart';

const _maroon = Color(0xFF5A0A33);
const _whatsGreen = Color(0xFF25D366);

class ReferAndEarnView extends GetView<ReferAndEarnController> {
  const ReferAndEarnView({super.key});

  void _openHowItWorks() {
    Get.bottomSheet(
      const _HowItWorksSheet(),
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
    );
  }

  Future<void> _openChooseFriend() async {
    controller.resetSearch();
    Get.bottomSheet(
      const _ChooseFriendSheet(),
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
    );
    // System permission dialog appears here; list fills in once allowed.
    await controller.loadContacts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Stack(
        children: [
          // Pink gradient header background
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: MediaQuery.of(context).size.height * 0.55,
            child: const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFFFFD0E4), Color(0xFFFFEAF3), Colors.white],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: controller.onBack,
                        icon: const Icon(
                          Icons.arrow_back,
                          color: AppColors.appTextDark,
                        ),
                      ),
                      IconButton(
                        onPressed: controller.onHistory,
                        icon: const Icon(
                          Icons.access_time,
                          color: AppColors.appTextDark,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        const SizedBox(height: 8),
                        Text(
                          'invite_friends_rewards'.tr,
                          style: AppTextStyle.size16MediumAppBlackText.copyWith(
                            color: _maroon,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'refer_and_earn'.tr,
                          style: AppTextStyle.size28BoldAppBlackText.copyWith(
                            color: _maroon,
                            fontSize: 32,
                          ),
                        ),
                        const SizedBox(height: 16),
                        const _Illustration(),
                        const SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            children: [
                              Expanded(
                                child: _RewardCard(
                                  tag: 'you_get'.tr,
                                  amount: '₹200',
                                  caption: 'on_successful_referrals'.tr,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: _RewardCard(
                                  tag: 'they_get'.tr,
                                  amount: '₹50',
                                  caption: 'after_first_booking'.tr,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 22),
                        GestureDetector(
                          onTap: _openHowItWorks,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFAFAFA),
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: AppColors.borderColor),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'how_it_works'.tr,
                                  style: AppTextStyle.size16MediumAppBlackText
                                      .copyWith(
                                        color: AppColors.appPrimaryColor,
                                      ),
                                ),
                                const SizedBox(width: 10),
                                const Icon(
                                  Icons.info_outline,
                                  size: 18,
                                  color: AppColors.appPrimaryColor,
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(22, 8, 22, 22),
                  child: _WhatsAppButton(onPressed: _openChooseFriend),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
class _Illustration extends StatelessWidget {
  const _Illustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 330,
      child: Image.asset(
        'assets/images/refer_hero.png',
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Transform.rotate(angle: -0.2, child: _phone(true)),
              const SizedBox(width: 28),
              Transform.rotate(angle: 0.3, child: _phone(false)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _phone(bool pink) => Container(
    width: 120,
    height: 210,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: pink ? AppColors.appPrimaryColor : Colors.white,
      borderRadius: BorderRadius.circular(22),
      border: Border.all(color: const Color(0xFF2B2B2B), width: 5),
    ),
    child: Text(
      'Snabbit',
      style: AppTextStyle.size16MediumAppBlackText.copyWith(
        color: pink ? Colors.white : AppColors.appPrimaryColor,
        fontWeight: FontWeight.w800,
      ),
    ),
  );
}

class _RewardCard extends StatelessWidget {
  final String tag, amount, caption;
  const _RewardCard({
    required this.tag,
    required this.amount,
    required this.caption,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topCenter,
      children: [
        Container(
          width: double.infinity,
          margin: const EdgeInsets.only(top: 12),
          padding: const EdgeInsets.fromLTRB(8, 26, 8, 18),
          decoration: BoxDecoration(
            color: const Color(0xFFFAFAFA),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.borderColor),
          ),
          child: Column(
            children: [
              Text(
                amount,
                style: AppTextStyle.size28BoldAppBlackText.copyWith(
                  color: AppColors.appPrimaryColor,
                  fontSize: 38,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                caption,
                textAlign: TextAlign.center,
                style: AppTextStyle.size14MediumAppBlackText,
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
          decoration: BoxDecoration(
            color: AppColors.appPrimaryColor,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            tag,
            style: AppTextStyle.size14MediumAppBlackText.copyWith(
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}

class _WhatsAppIcon extends StatelessWidget {
  final double size;
  final Color color;
  const _WhatsAppIcon({this.size = 26, this.color = _whatsGreen});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/icons/whatsapp.png',
      width: size,
      height: size,
      errorBuilder: (_, __, ___) =>
          Icon(Icons.chat_rounded, size: size, color: color),
    );
  }
}

class _WhatsAppButton extends StatelessWidget {
  final VoidCallback onPressed;
  const _WhatsAppButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 58,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.appPrimaryColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const _WhatsAppIcon(color: Colors.white),
            const SizedBox(width: 10),
            Text(
              'invite_via_whatsapp'.tr,
              style: AppTextStyle.size16SemiBoldWhiteText.copyWith(
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Bottom sheet: How it works?
// ---------------------------------------------------------------------------
class _SheetShell extends StatelessWidget {
  final Widget child;
  const _SheetShell({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: child,
    );
  }
}

class _CloseButton extends StatelessWidget {
  const _CloseButton();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: Get.back,
      child: Container(
        width: 40,
        height: 40,
        decoration: const BoxDecoration(
          color: Color(0xFFF1F1F1),
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.close, size: 18, color: AppColors.appTextDark),
      ),
    );
  }
}

class _HowItWorksSheet extends GetView<ReferAndEarnController> {
  const _HowItWorksSheet();

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).padding.bottom;
    return _SheetShell(
      child: Padding(
        padding: EdgeInsets.fromLTRB(22, 18, 22, 16 + bottom),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Align(
              alignment: Alignment.centerRight,
              child: _CloseButton(),
            ),
            Container(
              width: 70,
              height: 70,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.pinGradientStart,
                    AppColors.pinGradientEnd,
                  ],
                ),
              ),
              child: const Icon(
                Icons.card_giftcard_rounded,
                color: Colors.white,
                size: 36,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'how_it_works_q'.tr,
              style: AppTextStyle.size28BoldAppBlackText.copyWith(fontSize: 26),
            ),
            const SizedBox(height: 28),
            _Step(icon: Icons.share, text: 'step_share'.tr, last: false),
            _Step(
              icon: Icons.account_balance_wallet_rounded,
              text: 'step_friend_gets'.tr,
              last: false,
            ),
            _Step(
              icon: Icons.card_giftcard_rounded,
              text: 'step_you_get'.tr,
              last: true,
            ),
            const SizedBox(height: 22),
            _WhatsAppButton(
              onPressed: () {
                Get.back();
                const ReferAndEarnView()._openChooseFriend();
              },
            ),
            const SizedBox(height: 14),
            Text(
              'rewards_note'.tr,
              textAlign: TextAlign.center,
              style: AppTextStyle.size14RegularAppBlackText.copyWith(
                color: AppColors.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Step extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool last;
  const _Step({required this.icon, required this.text, required this.last});

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                  color: AppColors.appPrimarySoft,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 20, color: AppColors.appPrimaryColor),
              ),
              if (!last)
                Expanded(
                  child: Container(
                    width: 2,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    color: AppColors.appPrimarySoft,
                  ),
                ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: 10, bottom: last ? 0 : 24),
              child: Text(text, style: AppTextStyle.size18MediumAppBlackText),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Bottom sheet: Choose a friend
// ---------------------------------------------------------------------------
class _ChooseFriendSheet extends GetView<ReferAndEarnController> {
  const _ChooseFriendSheet();

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final kb = MediaQuery.of(context).viewInsets.bottom;
    return Padding(
      padding: EdgeInsets.only(bottom: kb),
      child: _SheetShell(
        child: SizedBox(
          height: h * 0.88 - kb.clamp(0, h * 0.3),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
            child: Column(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Text(
                      'choose_a_friend'.tr,
                      style: AppTextStyle.size28BoldAppBlackText.copyWith(
                        fontSize: 26,
                      ),
                    ),
                    const Align(
                      alignment: Alignment.centerRight,
                      child: _CloseButton(),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: controller.searchController,
                  onChanged: controller.onSearch,
                  style: AppTextStyle.size16MediumAppBlackText,
                  decoration: InputDecoration(
                    hintText: 'search'.tr,
                    hintStyle: AppTextStyle.size16MediumAppBlackText.copyWith(
                      color: AppColors.hintColor,
                    ),
                    prefixIcon: const Icon(
                      Icons.search,
                      color: AppColors.iconGrey,
                      size: 26,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 16),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: const BorderSide(
                        color: AppColors.borderColor,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: const BorderSide(
                        color: AppColors.appPrimaryColor,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'all_contacts'.tr,
                    style: AppTextStyle.size16MediumAppBlackText.copyWith(
                      color: AppColors.textMuted,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(child: _ContactsList()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ContactsList extends GetView<ReferAndEarnController> {
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoadingContacts.value) {
        return const Center(
          child: CircularProgressIndicator(color: AppColors.appPrimaryColor),
        );
      }
      if (controller.permissionDenied.value) {
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'contacts_permission_needed'.tr,
                textAlign: TextAlign.center,
                style: AppTextStyle.size14RegularAppBlackText,
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: 200,
                child: AppButton(
                  text: 'allow_contacts'.tr,
                  onPressed: controller.loadContacts,
                ),
              ),
            ],
          ),
        );
      }
      final list = controller.contacts;
      if (list.isEmpty) {
        return Center(
          child: Text(
            'no_contacts_found'.tr,
            style: AppTextStyle.size14RegularAppBlackText,
          ),
        );
      }
      return ListView.builder(
        padding: const EdgeInsets.only(bottom: 24),
        itemCount: list.length,
        itemBuilder: (_, i) => _ContactTile(contact: list[i]),
      );
    });
  }
}

class _ContactTile extends GetView<ReferAndEarnController> {
  final Contact contact;
  const _ContactTile({required this.contact});

  @override
  Widget build(BuildContext context) {
    final name = contact.displayName;
    final phone = contact.phones.first.number;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.appPrimarySoft,
              shape: BoxShape.circle,
            ),
            child: Text(
              name.isEmpty ? '?' : name[0].toUpperCase(),
              style: AppTextStyle.size18MediumAppBlackText.copyWith(
                color: AppColors.appPrimaryColor,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.size16MediumAppBlackText.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  phone,
                  style: AppTextStyle.size14RegularAppBlackText.copyWith(
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => controller.sendViaWhatsApp(contact),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.successStrong, width: 1.5),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const _WhatsAppIcon(size: 22),
                  const SizedBox(width: 8),
                  Text(
                    'send'.tr,
                    style: AppTextStyle.size16MediumAppBlackText.copyWith(
                      color: AppColors.successStrong,
                      fontWeight: FontWeight.w600,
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
}
