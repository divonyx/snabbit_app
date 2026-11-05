import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../theme/app_colors.dart';
import '../theme/app_textstyle.dart';

/// Usage: AppSnackbar.success('Saved'), AppSnackbar.error('Failed') ...
class AppSnackbar {
  AppSnackbar._();

  static void success(String message, {String? title}) => _show(
    message: message,
    title: title,
    bg: AppColors.successBg,
    fg: AppColors.successText,
    icon: Icons.check_circle_rounded,
  );

  static void error(String message, {String? title}) => _show(
    message: message,
    title: title,
    bg: AppColors.errorBg,
    fg: AppColors.errorText,
    icon: Icons.error_rounded,
  );

  static void warning(String message, {String? title}) => _show(
    message: message,
    title: title,
    bg: AppColors.warningBg,
    fg: AppColors.warningText,
    icon: Icons.warning_amber_rounded,
  );

  static void info(String message, {String? title}) => _show(
    message: message,
    title: title,
    bg: AppColors.infoBg,
    fg: AppColors.infoText,
    icon: Icons.info_rounded,
  );

  static void _show({
    required String message,
    required Color bg,
    required Color fg,
    required IconData icon,
    String? title,
  }) {
    if (message.trim().isEmpty) return;
    if (Get.isSnackbarOpen) Get.closeCurrentSnackbar();

    Get.snackbar(
      '',
      '',
      titleText: title == null
          ? const SizedBox.shrink()
          : Text(
              title,
              style: AppTextStyle.size14MediumAppBlackText.copyWith(
                color: fg,
                fontWeight: FontWeight.w700,
              ),
            ),
      messageText: Text(
        message,
        style: AppTextStyle.size14MediumAppBlackText.copyWith(color: fg),
      ),
      icon: Icon(icon, color: fg),
      shouldIconPulse: false,
      backgroundColor: bg,
      borderColor: fg.withValues(alpha: 0.25),
      borderWidth: 1,
      borderRadius: 14,
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      snackPosition: SnackPosition.TOP,
      duration: const Duration(seconds: 3),
      isDismissible: true,
      forwardAnimationCurve: Curves.easeOutCubic,
    );
  }
}
