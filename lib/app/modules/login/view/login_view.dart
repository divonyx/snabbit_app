import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../reusability/theme/app_colors.dart';
import '../../../../reusability/theme/app_textstyle.dart';
import '../../../../reusability/widgets/service_cards_header.dart';
import '../controller/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          behavior: HitTestBehavior.opaque,
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Column(
              children: [
                const ServiceCardsHeader(),
                const SizedBox(height: 36),
                Text('Snabbit', style: AppTextStyle.brandLogo(size: 60)),
                const SizedBox(height: 8),
                Text(
                  'tagline'.tr,
                  style: AppTextStyle.size24BoldAppBlackText.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: 22,
                  ),
                ),
                const SizedBox(height: 56),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          _CountryPicker(controller: controller),
                          const SizedBox(width: 12),
                          Expanded(child: _PhoneField(controller: controller)),
                        ],
                      ),
                      const SizedBox(height: 20),
                      _ProceedButton(controller: controller),
                    ],
                  ),
                ),
                const SizedBox(height: 56),
                const _TermsText(),
                SizedBox(height: MediaQuery.of(context).padding.bottom + 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Country picker (flag + dropdown arrow)
// ---------------------------------------------------------------------------
class _CountryPicker extends StatelessWidget {
  final LoginController controller;

  const _CountryPicker({required this.controller});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<Country>(
      padding: EdgeInsets.zero,
      offset: const Offset(0, 62),
      color: AppColors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.borderColor, width: 1),
      ),
      constraints: const BoxConstraints(minWidth: 200, maxHeight: 300),
      onOpened: () => FocusManager.instance.primaryFocus?.unfocus(),
      onSelected: controller.selectCountry,
      itemBuilder: (context) {
        return LoginController.countries.map((country) {
          final isSelected =
              country.code == controller.selectedCountry.value.code;
          return PopupMenuItem<Country>(
            value: country,
            child: Row(
              children: [
                Text(country.flag, style: const TextStyle(fontSize: 20)),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    country.name,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.size14MediumAppBlackText.copyWith(
                      color: isSelected
                          ? AppColors.appPrimaryColor
                          : AppColors.appTextDark,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  country.dialCode,
                  style: AppTextStyle.size14RegularAppBlackText,
                ),
              ],
            ),
          );
        }).toList();
      },
      child: Container(
        height: 56,
        width: 72,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.borderColor, width: 1.5),
        ),
        child: Obx(
          () => Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                controller.selectedCountry.value.flag,
                style: const TextStyle(fontSize: 22),
              ),
              const SizedBox(width: 2),
              const Icon(
                Icons.arrow_drop_down_rounded,
                size: 20,
                color: AppColors.appTextDark,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Phone number field
// ---------------------------------------------------------------------------
class _PhoneField extends StatelessWidget {
  final LoginController controller;

  const _PhoneField({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      padding: const EdgeInsets.only(left: 18, right: 10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderColor, width: 1.5),
      ),
      child: Row(
        children: [
          Obx(
            () => Text(
              controller.selectedCountry.value.dialCode,
              style: AppTextStyle.size18MediumAppBlackText,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: controller.phoneController,
              focusNode: controller.focusNode,
              onChanged: controller.onPhoneChanged,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => controller.onProceed(),
              cursorColor: AppColors.appPrimaryColor,
              inputFormatters: controller.phoneInputFormatters,
              style: AppTextStyle.size18MediumAppBlackText,
              decoration: InputDecoration(
                isDense: true,
                border: InputBorder.none,
                hintText: 'enter_mobile_number'.tr,
                hintStyle: AppTextStyle.size18MediumAppBlackText.copyWith(
                  color: AppColors.hintColor,
                ),
              ),
            ),
          ),
          Obx(
            () => controller.phone.value.isEmpty
                ? const SizedBox(width: 4)
                : GestureDetector(
                    onTap: controller.clearPhone,
                    child: Container(
                      width: 26,
                      height: 26,
                      decoration: const BoxDecoration(
                        color: AppColors.clearBg,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.close_rounded,
                        size: 16,
                        color: AppColors.iconGrey,
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Proceed button (light pink when disabled, solid pink when 10 digits)
// ---------------------------------------------------------------------------
class _ProceedButton extends StatelessWidget {
  final LoginController controller;

  const _ProceedButton({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final enabled = controller.isValid;
      return GestureDetector(
        onTap: enabled ? controller.onProceed : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 56,
          width: double.infinity,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: enabled
                ? AppColors.appPrimaryColor
                : AppColors.appPrimaryLight,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            'proceed'.tr,
            style: AppTextStyle.size16SemiBoldWhiteText.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      );
    });
  }
}

// ---------------------------------------------------------------------------
// Terms & privacy footer
// ---------------------------------------------------------------------------
class _TermsText extends StatelessWidget {
  const _TermsText();

  @override
  Widget build(BuildContext context) {
    final linkStyle = AppTextStyle.size14MediumAppBlackText.copyWith(
      decoration: TextDecoration.underline,
      fontWeight: FontWeight.w400,
    );

    return Column(
      children: [
        Text('terms_prefix'.tr, style: AppTextStyle.size14RegularAppBlackText),
        const SizedBox(height: 4),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'terms_of_use'.tr,
                style: linkStyle,
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    // TODO: open terms page
                  },
              ),
              TextSpan(
                text: ' & ',
                style: AppTextStyle.size14MediumAppBlackText.copyWith(
                  fontWeight: FontWeight.w400,
                ),
              ),
              TextSpan(
                text: 'privacy_policy'.tr,
                style: linkStyle,
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    // TODO: open privacy page
                  },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
