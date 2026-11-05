import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_textstyle.dart';

/// Primary full-width button used across the app.
///
/// AppButton(text: 'Continue', onPressed: ..., isDisabled: !valid, isLoading: loading)
class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isDisabled;
  final double height;
  final double radius;
  final Color? backgroundColor;
  final Color? disabledColor;
  final TextStyle? textStyle;
  final Widget? icon;

  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
    this.height = 56,
    this.radius = 16,
    this.backgroundColor,
    this.disabledColor,
    this.textStyle,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final bool enabled = !isDisabled && !isLoading && onPressed != null;
    final Color bg = isDisabled
        ? (disabledColor ?? AppColors.buttonDisabled)
        : (backgroundColor ?? AppColors.appPrimaryColor);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(radius),
          onTap: enabled ? onPressed : null,
          child: Center(
            child: isLoading
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      color: AppColors.white,
                    ),
                  )
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (icon != null) ...[icon!, const SizedBox(width: 8)],
                      Text(
                        text,
                        style:
                            textStyle ??
                            AppTextStyle.size16SemiBoldWhiteText.copyWith(
                              fontSize: 18,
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
