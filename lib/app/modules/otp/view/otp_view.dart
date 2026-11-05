import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../reusability/theme/app_colors.dart';
import '../../../../reusability/theme/app_textstyle.dart';
import '../controller/otp_controller.dart';

class OtpView extends GetView<OtpController> {
  const OtpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          onPressed: Get.back,
          icon: const Icon(
            Icons.arrow_back_rounded,
            color: AppColors.iconGrey,
            size: 28,
          ),
        ),
        title: Text('Snabbit', style: AppTextStyle.brandLogo(size: 30)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 56),
              const _LockIcon(),
              const SizedBox(height: 20),
              Text(
                'enter_otp'.tr,
                style: AppTextStyle.size28BoldAppBlackText.copyWith(
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),
              _SentToRow(controller: controller),
              const SizedBox(height: 28),
              _OtpBoxes(controller: controller),
              const SizedBox(height: 28),
              _ResendOrVerified(controller: controller),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Pink lock icon inside a soft circle
// ---------------------------------------------------------------------------
class _LockIcon extends StatelessWidget {
  const _LockIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 84,
      height: 84,
      decoration: const BoxDecoration(
        color: AppColors.appPrimarySoft,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Container(
          width: 44,
          height: 44,
          alignment: Alignment.center,
          child: const Icon(
            Icons.lock_rounded,
            size: 42,
            color: Color(0xFFFF6FA5),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// "Sent to +91 70169 01089 ✎"
// ---------------------------------------------------------------------------
class _SentToRow extends StatelessWidget {
  final OtpController controller;

  const _SentToRow({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Flexible(
            child: Text(
              '${'sent_to'.tr} ${controller.dialCode.value} ${controller.formattedPhone}',
              style: AppTextStyle.size18MediumAppBlackText.copyWith(
                color: AppColors.textMuted,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: controller.editNumber,
            child: const Icon(
              Icons.edit_outlined,
              size: 20,
              color: AppColors.appPrimaryColor,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// 4 OTP boxes driven by one hidden TextField
// ---------------------------------------------------------------------------
class _OtpBoxes extends StatelessWidget {
  final OtpController controller;

  const _OtpBoxes({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Hidden input that receives the keyboard / SMS autofill
        SizedBox(
          width: 1,
          height: 1,
          child: Opacity(
            opacity: 0,
            child: TextField(
              controller: controller.otpTextController,
              focusNode: controller.focusNode,
              keyboardType: TextInputType.number,
              autofillHints: const [AutofillHints.oneTimeCode],
              enableInteractiveSelection: false,
              showCursor: false,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(OtpController.otpLength),
              ],
              onChanged: controller.onOtpChanged,
            ),
          ),
        ),
        GestureDetector(
          onTap: controller.focusInput,
          behavior: HitTestBehavior.opaque,
          child: Obx(() {
            final value = controller.otp.value;
            final status = controller.status.value;
            final hasFocus = controller.focusNode.hasFocus;
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(OtpController.otpLength, (i) {
                final digit = i < value.length ? value[i] : '';
                final isActive = status == OtpStatus.idle && i == value.length;
                return Padding(
                  padding: EdgeInsets.only(
                    right: i == OtpController.otpLength - 1 ? 0 : 14,
                  ),
                  child: _OtpBox(
                    digit: digit,
                    status: status,
                    isActive: isActive,
                    // keep pink highlight even if focus is momentarily lost
                    showActive: isActive && (hasFocus || value.isEmpty),
                  ),
                );
              }),
            );
          }),
        ),
      ],
    );
  }
}

class _OtpBox extends StatelessWidget {
  final String digit;
  final OtpStatus status;
  final bool isActive;
  final bool showActive;

  const _OtpBox({
    required this.digit,
    required this.status,
    required this.isActive,
    required this.showActive,
  });

  @override
  Widget build(BuildContext context) {
    final bool verified = status == OtpStatus.verified;
    final bool error = status == OtpStatus.error;

    Color borderColor = AppColors.borderColor;
    double borderWidth = 1.5;
    Color textColor = AppColors.appTextDark;

    if (verified) {
      borderColor = AppColors.successBorder;
      textColor = AppColors.successText;
    } else if (error) {
      borderColor = AppColors.errorBorder;
      textColor = AppColors.errorText;
    } else if (showActive) {
      borderColor = AppColors.appPrimaryColor;
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      width: 68,
      height: 76,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: borderColor, width: borderWidth),
      ),
      child: digit.isEmpty
          ? Container(
              width: 9,
              height: 9,
              decoration: const BoxDecoration(
                color: AppColors.dotGrey,
                shape: BoxShape.circle,
              ),
            )
          : Text(
              digit,
              style: AppTextStyle.size28BoldAppBlackText.copyWith(
                color: textColor,
                fontWeight: FontWeight.w600,
              ),
            ),
    );
  }
}

// ---------------------------------------------------------------------------
// Resend timer / Resend button / Verified / Error message
// ---------------------------------------------------------------------------
class _ResendOrVerified extends StatelessWidget {
  final OtpController controller;

  const _ResendOrVerified({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final status = controller.status.value;

      if (status == OtpStatus.verified) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.check_circle_outline_rounded,
              color: AppColors.successText,
              size: 28,
            ),
            const SizedBox(width: 10),
            Text(
              'verified'.tr,
              style: AppTextStyle.size22MediumAppBlackText.copyWith(
                color: AppColors.successText,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        );
      }

      if (status == OtpStatus.error) {
        return Text(
          'invalid_otp'.tr,
          style: AppTextStyle.size16MediumAppBlackText.copyWith(
            color: AppColors.errorText,
          ),
        );
      }

      final seconds = controller.secondsLeft.value;
      if (seconds > 0) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'resend_available_in'.tr,
              style: AppTextStyle.size22MediumAppBlackText.copyWith(
                color: AppColors.textLight,
                fontSize: 20,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '$seconds s',
              style: AppTextStyle.size22MediumAppBlackText.copyWith(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        );
      }

      return GestureDetector(
        onTap: controller.resendOtp,
        child: Text(
          'resend_otp'.tr,
          style: AppTextStyle.size22MediumAppBlackText.copyWith(
            color: AppColors.appPrimaryColor,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      );
    });
  }
}
