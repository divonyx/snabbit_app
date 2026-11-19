import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../reusability/shared/app_button.dart';
import '../../../../reusability/shared/common_luxury_background.dart';
import '../../../../reusability/theme/app_colors.dart';
import '../../../../reusability/theme/app_textstyle.dart';
import '../controller/register_controller.dart';
import 'package:google_fonts/google_fonts.dart';

class RegisterView extends GetView<RegisterController> {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) controller.onBack();
      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          backgroundColor: AppColors.white,
          elevation: 0,
          centerTitle: true,
          leading: IconButton(
            onPressed: controller.onBack,
            icon: const Icon(
              Icons.chevron_left_rounded,
              size: 38,
              color: AppColors.chevron,
            ),
          ),
          title: Text('Snabbit', style: AppTextStyle.brandLogo(size: 30)),
        ),
        body: CommonLuxuryBackground(
          child: Column(
            children: [
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => FocusScope.of(context).unfocus(),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        const SizedBox(height: 56),
                        const _UserIcon(),
                        const SizedBox(height: 28),
                        Text(
                          'whats_your_name'.tr,
                          textAlign: TextAlign.center,
                          style: AppTextStyle.size28BoldAppBlackText.copyWith(
                            fontSize: 32,
                          ),
                        ),
                        const SizedBox(height: 36),
                        _NameField(controller: controller),
                        Obx(
                          () => controller.nameError.value.isNotEmpty
                              ? Padding(
                                  padding: const EdgeInsets.only(
                                    top: 6,
                                    left: 4,
                                  ),
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      controller.nameError.value,
                                      style: GoogleFonts.plusJakartaSans(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w500,
                                        color: const Color(0xFFE11D48),
                                      ),
                                    ),
                                  ),
                                )
                              : const SizedBox.shrink(),
                        ),
                        const SizedBox(height: 16),
                        _GenderRow(controller: controller),
                        Obx(
                          () => controller.genderError.value.isNotEmpty
                              ? Padding(
                                  padding: const EdgeInsets.only(
                                    top: 6,
                                    left: 4,
                                  ),
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      controller.genderError.value,
                                      style: GoogleFonts.plusJakartaSans(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w500,
                                        color: const Color(0xFFE11D48),
                                      ),
                                    ),
                                  ),
                                )
                              : const SizedBox.shrink(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Obx(
                      () => AppButton(
                        text: 'continue_text'.tr,
                        isDisabled: false,
                        backgroundColor: controller.isValid
                            ? AppColors.appPrimaryColor
                            : const Color(0xFFFFC4DC),
                        isLoading: controller.isLoading.value,
                        onPressed: controller.onContinue,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const _TermsText(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _UserIcon extends StatelessWidget {
  const _UserIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 84,
      height: 84,
      decoration: const BoxDecoration(
        color: AppColors.appPrimarySoft,
        shape: BoxShape.circle,
      ),
      child: const Center(
        child: Icon(
          Icons.people_alt_rounded,
          size: 40,
          color: Color(0xFFFF6FA5),
        ),
      ),
    );
  }
}

class _NameField extends StatelessWidget {
  final RegisterController controller;

  const _NameField({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final focused = controller.isFocused.value;
      final hasText = controller.name.value.isNotEmpty;

      return AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: 56,
        padding: const EdgeInsets.only(left: 20, right: 12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: controller.nameError.value.isNotEmpty
                ? const Color(0xFFE11D48)
                : (focused ? AppColors.appPrimaryColor : AppColors.borderColor),
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller.nameController,
                focusNode: controller.nameFocus,
                onChanged: controller.onNameChanged,
                textCapitalization: TextCapitalization.words,
                keyboardType: TextInputType.name,
                textInputAction: TextInputAction.done,
                cursorColor: AppColors.appPrimaryColor,
                inputFormatters: [
                  LengthLimitingTextInputFormatter(40),
                  FilteringTextInputFormatter.deny(RegExp(r'[0-9]')),
                ],
                style: AppTextStyle.size18MediumAppBlackText,
                decoration: InputDecoration(
                  isDense: true,
                  border: InputBorder.none,
                  hintText: 'enter_your_name'.tr,
                  hintStyle: AppTextStyle.size18MediumAppBlackText.copyWith(
                    color: AppColors.hintColor,
                  ),
                ),
              ),
            ),
            if (hasText)
              GestureDetector(
                onTap: controller.clearName,
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: const BoxDecoration(
                    color: AppColors.clearBg,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.close_rounded,
                    size: 18,
                    color: AppColors.clearIcon,
                  ),
                ),
              ),
          ],
        ),
      );
    });
  }
}

class _GenderRow extends StatelessWidget {
  final RegisterController controller;

  const _GenderRow({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => AnimatedSize(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        alignment: Alignment.topCenter,
        child: controller.showGender
            ? Row(
                children: [
                  for (
                    int i = 0;
                    i < RegisterController.genders.length;
                    i++
                  ) ...[
                    if (i > 0) const SizedBox(width: 12),
                    Expanded(
                      child: _GenderChip(
                        label: RegisterController.genders[i].toLowerCase().tr,
                        selected:
                            controller.gender.value ==
                            RegisterController.genders[i],
                        onTap: () => controller.selectGender(
                          RegisterController.genders[i],
                        ),
                      ),
                    ),
                  ],
                ],
              )
            : const SizedBox(width: double.infinity, height: 0),
      ),
    );
  }
}

class _GenderChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _GenderChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: 48,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.appPrimarySoft : AppColors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? AppColors.appPrimaryColor : AppColors.borderColor,
            width: 1.5,
          ),
        ),
        child: Text(label, style: AppTextStyle.size16MediumAppBlackText),
      ),
    );
  }
}

class _TermsText extends StatelessWidget {
  const _TermsText();

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        style: AppTextStyle.size14RegularAppBlackText,
        children: [
          TextSpan(text: '${'register_terms_prefix'.tr} '),
          TextSpan(
            text: '${'privacy_policy'.tr},',
            style: AppTextStyle.size14MediumAppBlackText.copyWith(
              decoration: TextDecoration.underline,
              fontWeight: FontWeight.w400,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                // TODO: open privacy policy page
              },
          ),
          TextSpan(text: '\n${'expert_safety'.tr}'),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }
}
