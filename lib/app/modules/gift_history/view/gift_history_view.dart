import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../reusability/theme/app_colors.dart';
import '../../../../reusability/theme/app_textstyle.dart';
import '../controller/gift_history_controller.dart';

class GiftHistoryView extends GetView<GiftHistoryController> {
  const GiftHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      appBar: AppBar(
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        shadowColor: Colors.black,

        centerTitle: false,
        titleSpacing: 0,

        leading: IconButton(
          onPressed: controller.onBack,
          icon: const Icon(Icons.arrow_back, color: AppColors.appTextDark),
        ),

        title: Text(
          'gift_history'.tr,
          style: AppTextStyle.size22MediumAppBlackText.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),

        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
              color: const Color(0xFFEDEDED),
            ),
          ),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.appPrimaryColor),
          );
        }
        if (controller.claimedInvites.isEmpty) return const _EmptyState();
        // TODO: build the claimed invites list here.
        return const SizedBox.shrink();
      }),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 190,
            height: 110,
            child: Stack(
              children: [
                // gift circle (left)
                Positioned(
                  left: 0,
                  top: 0,
                  child: Container(
                    width: 108,
                    height: 108,
                    padding: const EdgeInsets.all(22),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [AppColors.pinGradientStart, Color(0xFFD10A66)],
                      ),
                    ),
                    child: Image.asset(
                      'assets/images/gift_history.png',
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => const Icon(
                        Icons.card_giftcard_rounded,
                        color: Colors.white,
                        size: 48,
                      ),
                    ),
                  ),
                ),
                // person circle (right, overlapping)
                Positioned(
                  left: 90,
                  top: 5,
                  child: Container(
                    width: 100,
                    height: 100,
                    padding: const EdgeInsets.all(26),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFFFCFCFC),
                    ),
                    child: Image.asset(
                      'assets/images/person_gift_history.png',
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => const Icon(
                        Icons.person_add_alt_1_rounded,
                        color: AppColors.appPrimaryColor,
                        size: 40,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'no_invite_claimed'.tr,
            style: AppTextStyle.size22MediumAppBlackText.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
