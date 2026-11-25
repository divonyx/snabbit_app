import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controller/refer_and_earn_controller.dart';

const _maroon = Color(0xFF5A0A33);
const _pinkBadge = Color(0xFFFF007A);
const _whatsGreen = Color(0xFF25D366);

class ReferAndEarnView extends GetView<ReferAndEarnController> {
  const ReferAndEarnView({super.key});

  void _openHowItWorks(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => const _HowItWorksSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottomPad = MediaQuery.of(context).padding.bottom;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    children: [
                      // ---------- Pink gradient + illustration (dome shape) ----------
                      Expanded(
                        child: ClipPath(
                          clipper: _BowlClipper(),
                          child: Container(
                            width: double.infinity,
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [Color(0xFFFFC9E3), Color(0xFFFFF0F7)],
                              ),
                            ),
                            child: SafeArea(
                              bottom: false,
                              child: Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.fromLTRB(
                                      6,
                                      4,
                                      16,
                                      0,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        IconButton(
                                          onPressed: controller.onBack,
                                          icon: const Icon(
                                            Icons.arrow_back,
                                            color: Color(0xFF1E1E1E),
                                            size: 24,
                                          ),
                                        ),
                                        GestureDetector(
                                          onTap: () => _openHowItWorks(context),
                                          behavior: HitTestBehavior.opaque,
                                          child: Container(
                                            width: 32,
                                            height: 32,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                color: _maroon,
                                                width: 1.8,
                                              ),
                                            ),
                                            alignment: Alignment.center,
                                            child: Text(
                                              '?',
                                              style:
                                                  GoogleFonts.plusJakartaSans(
                                                    fontSize: 18,
                                                    fontWeight: FontWeight.w700,
                                                    color: _maroon,
                                                    height: 1.1,
                                                  ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  // "Link copied" banner
                                  Obx(() {
                                    if (!controller.isCopied.value) {
                                      return const SizedBox.shrink();
                                    }
                                    return Container(
                                      width: double.infinity,
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 4,
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 11,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFFFE8D6),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      alignment: Alignment.center,
                                      child: Text(
                                        'link_copied'.tr,
                                        style: GoogleFonts.plusJakartaSans(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color: const Color(0xFF1E1E1E),
                                        ),
                                      ),
                                    );
                                  }),

                                  const SizedBox(height: 14),
                                  Text(
                                    'invite_friend_to_try'.tr,
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      color: _maroon,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    'refer_and_earn'.tr,
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 34,
                                      fontWeight: FontWeight.w800,
                                      color: _maroon,
                                      letterSpacing: -0.5,
                                    ),
                                  ),

                                  Expanded(
                                    child: Padding(
                                      padding: EdgeInsets.zero,
                                      child: Transform.translate(
                                        offset: const Offset(0, 14),
                                        child: Transform.scale(
                                          scale: 1.1,
                                          alignment: Alignment.bottomCenter,
                                          child: Image.asset(
                                            'assets/images/refer_and_earn.png',
                                            width: double.infinity,
                                            fit: BoxFit.contain,
                                            alignment: Alignment.bottomCenter,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 45),

                      // ---------- Reward cards ----------
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            Expanded(
                              child: _RewardCard(
                                badgeText: 'you_get'.tr,
                                amount: '₹200',
                                subtitle: 'after_their_1st_booking'.tr,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: _RewardCard(
                                badgeText: 'they_get'.tr,
                                amount: '₹50',
                                subtitle: 'on_their_1st_booking'.tr,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 80),

                      // ---------- Buttons ----------
                      Padding(
                        padding: EdgeInsets.fromLTRB(20, 0, 20, 16 + bottomPad),
                        child: Row(
                          children: [
                            Expanded(
                              child: _CopyLinkButton(
                                onTap: controller.copyLink,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: _WhatsAppShareButton(
                                onTap: controller.shareToWhatsApp,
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
          },
        ),
      ),
    );
  }
}

/// Pink area whose bottom edge curves downward in the middle
/// (sides higher, centre lower), like the reference design.
class _BowlClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    const c = 70.0; // how much the centre dips below the sides
    return Path()
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height - c)
      ..quadraticBezierTo(size.width / 2, size.height + c, 0, size.height - c)
      ..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class _RewardCard extends StatelessWidget {
  final String badgeText;
  final String amount;
  final String subtitle;

  const _RewardCard({
    required this.badgeText,
    required this.amount,
    required this.subtitle,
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
          padding: const EdgeInsets.fromLTRB(6, 16, 6, 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFF1F1F1), width: 1.0),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                amount,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  color: _maroon,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                maxLines: 1,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF1E1E1E),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: 0,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4.5),
            decoration: BoxDecoration(
              color: const Color(0xFFFF007A),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              badgeText,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _CopyLinkButton extends StatelessWidget {
  final VoidCallback onTap;

  const _CopyLinkButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 52,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFCBD5E1), width: 1.2),
        ),
        child: Text(
          'copy_link'.tr,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF1E293B),
          ),
        ),
      ),
    );
  }
}

class _WhatsAppShareButton extends StatelessWidget {
  final VoidCallback onTap;

  const _WhatsAppShareButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 52,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: _whatsGreen,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: _whatsGreen.withOpacity(0.25),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/icons/whatsapp_refer_earn.png',
              width: 24,
              height: 24,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 8),
            Text(
              'share'.tr,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// How it works? Bottom Sheet
// ---------------------------------------------------------------------------
class _HowItWorksSheet extends StatelessWidget {
  const _HowItWorksSheet();

  ReferAndEarnController get controller => Get.find<ReferAndEarnController>();

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.fromLTRB(20, 14, 20, 16 + bottomInset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Close button at top right
          Align(
            alignment: Alignment.topRight,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              behavior: HitTestBehavior.opaque,
              child: Container(
                width: 32,
                height: 32,
                decoration: const BoxDecoration(
                  color: Color(0xFFF8FAFC),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.close_rounded,
                  size: 18,
                  color: Color(0xFF64748B),
                ),
              ),
            ),
          ),
          const SizedBox(height: 4),

          // Circle with 3D Gift Box Image
          Container(
            width: 74,
            height: 74,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFFF1493), Color(0xFFD10A66)],
              ),
            ),
            padding: const EdgeInsets.all(12),
            child: Image.asset(
              'assets/images/gift_history.png',
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 16),

          // Title
          Text(
            'how_it_works_q'.tr,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 26),

          // Steps Timeline
          _buildStep(
            icon: Icons.share_rounded,
            text: 'step_share'.tr,
            isLast: false,
          ),
          _buildStep(
            icon: Icons.account_balance_wallet_rounded,
            text: 'step_friend_gets'.tr,
            isLast: false,
          ),
          _buildStep(
            icon: Icons.card_giftcard_rounded,
            text: 'step_you_get'.tr,
            isLast: true,
          ),
          const SizedBox(height: 24),

          // Bottom Action Buttons
          Row(
            children: [
              Expanded(
                child: _CopyLinkButton(
                  onTap: () {
                    controller.copyLink();
                    Navigator.pop(context);
                  },
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _WhatsAppShareButton(
                  onTap: () {
                    Navigator.pop(context);
                    controller.shareToWhatsApp();
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Disclaimer note
          Text(
            'rewards_note'.tr,
            textAlign: TextAlign.center,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStep({
    required IconData icon,
    required String text,
    required bool isLast,
  }) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: const BoxDecoration(
                  color: Color(0xFFFFF0F5),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 20, color: _pinkBadge),
              ),
              if (!isLast)
                Expanded(
                  child: Container(width: 2, color: const Color(0xFFFFD4E2)),
                ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Container(
              alignment: Alignment.centerLeft,
              padding: EdgeInsets.only(bottom: isLast ? 0 : 26),
              child: Text(
                text,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1E293B),
                  height: 1.35,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
