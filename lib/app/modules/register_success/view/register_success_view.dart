import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../reusability/shared/common_luxury_background.dart';
import '../../../../reusability/theme/app_colors.dart';
import '../../../../reusability/theme/app_textstyle.dart';
import '../controller/register_success_controller.dart';

class RegisterSuccessView extends GetView<RegisterSuccessController> {
  const RegisterSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: CommonLuxuryBackground(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.0, end: 1.0),
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeOutBack,
                  builder: (context, value, child) =>
                      Transform.scale(scale: value, child: child),
                  child: const _SuccessBadge(),
                ),
                const SizedBox(height: 32),
                Text(
                  'youre_registered'.tr,
                  textAlign: TextAlign.center,
                  style: AppTextStyle.size28BoldAppBlackText.copyWith(
                    fontSize: 32,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SuccessBadge extends StatelessWidget {
  const _SuccessBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 104,
      height: 104,
      decoration: const BoxDecoration(
        color: AppColors.successSoft,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AppColors.successStrong,
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(
            Icons.check_rounded,
            color: AppColors.white,
            size: 30,
          ),
        ),
      ),
    );
  }
}
