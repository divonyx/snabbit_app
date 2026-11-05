import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../reusability/shared/app_button.dart';
import '../../../../reusability/theme/app_colors.dart';
import '../../../../reusability/theme/app_textstyle.dart';
import '../controller/home_details_controller.dart';

class HomeDetailsView extends GetView<HomeDetailsController> {
  const HomeDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            _Header(controller: controller),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'personalize_title'.tr,
                      style: AppTextStyle.size28BoldAppBlackText.copyWith(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 28),
                    Text('select_home_size'.tr, style: _sectionStyle),
                    const SizedBox(height: 16),
                    _SizeGrid(controller: controller),
                    Obx(
                      () => controller.selectedSize.value < 0
                          ? const SizedBox.shrink()
                          : _MoreAbout(controller: controller),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: Obx(
                () => AppButton(
                  text: 'continue'.tr,
                  isDisabled: !controller.canContinue,
                  onPressed: controller.onContinue,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

TextStyle get _sectionStyle =>
    AppTextStyle.size18MediumAppBlackText.copyWith(fontWeight: FontWeight.w600);

class _Header extends StatelessWidget {
  final HomeDetailsController controller;

  const _Header({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 20, 0),
      child: Row(
        children: [
          IconButton(
            onPressed: controller.onBack,
            icon: const Icon(Icons.arrow_back, color: AppColors.appTextDark),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              'home_details'.tr,
              style: AppTextStyle.size18MediumAppBlackText.copyWith(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          GestureDetector(
            onTap: controller.onSkip,
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: Text(
                'skip'.tr,
                style: AppTextStyle.size16MediumAppBlackText.copyWith(
                  color: AppColors.textLight,
                  fontWeight: FontWeight.w500,
                  decoration: TextDecoration.underline,
                  decorationColor: AppColors.textLight,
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
// 3 x 2 home size grid
// ---------------------------------------------------------------------------
class _SizeGrid extends StatelessWidget {
  final HomeDetailsController controller;

  const _SizeGrid({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final sel = controller.selectedSize.value;
      return Column(
        children: [
          for (int row = 0; row < 2; row++) ...[
            if (row > 0) const SizedBox(height: 12),
            Row(
              children: [
                for (int c = 0; c < 3; c++) ...[
                  if (c > 0) const SizedBox(width: 12),
                  Expanded(
                    child: _SizeCard(
                      size: HomeDetailsController.sizes[row * 3 + c],
                      selected: sel == row * 3 + c,
                      onTap: () => controller.selectSize(row * 3 + c),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ],
      );
    });
  }
}

class _SizeCard extends StatelessWidget {
  final HomeSize size;
  final bool selected;
  final VoidCallback onTap;

  const _SizeCard({
    required this.size,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: 96,
        padding: const EdgeInsets.fromLTRB(8, 10, 8, 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.appPrimarySoft : AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? AppColors.appPrimaryColor : AppColors.borderColor,
            width: selected ? 1.8 : 1.4,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: Image.asset(
                size.asset,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.home_work_rounded,
                  size: 40,
                  color: AppColors.pinGradientEnd,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              size.label,
              maxLines: 1,
              style: AppTextStyle.size16MediumAppBlackText.copyWith(
                color: selected
                    ? AppColors.appPrimaryColor
                    : AppColors.textMuted,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// "More about your home"
// ---------------------------------------------------------------------------
class _MoreAbout extends StatelessWidget {
  final HomeDetailsController controller;

  const _MoreAbout({required this.controller});

  @override
  Widget build(BuildContext context) {
    final c = controller;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 28),
        Text('more_about_home'.tr, style: _sectionStyle),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.borderColor, width: 1.4),
          ),
          child: Column(
            children: [
              _CounterRow(
                icon: Icons.people_outline_rounded,
                label: 'residents'.tr,
                value: c.residents,
                min: 1,
                controller: c,
              ),
              const SizedBox(height: 14),
              _CounterRow(
                icon: Icons.bathtub_outlined,
                label: 'bathrooms'.tr,
                value: c.bathrooms,
                min: 1,
                controller: c,
              ),
              const SizedBox(height: 14),
              _CounterRow(
                icon: Icons.air_rounded,
                label: 'balconies'.tr,
                value: c.balconies,
                min: 0,
                controller: c,
              ),
              const SizedBox(height: 14),
              _PetsRow(controller: c),
              Obx(
                () => c.hasPets.value
                    ? _PetChoices(controller: c)
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CounterRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final RxInt value;
  final int min;
  final HomeDetailsController controller;

  const _CounterRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.min,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 24, color: AppColors.iconGrey),
        const SizedBox(width: 14),
        Expanded(
          child: Text(
            label,
            style: AppTextStyle.size16MediumAppBlackText.copyWith(
              fontSize: 17,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Obx(() {
          final atMin = value.value <= min;
          return Container(
            height: 44,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.borderColor, width: 1.4),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _StepButton(
                  icon: Icons.remove_rounded,
                  enabled: !atMin,
                  onTap: () => controller.decrement(value, min: min),
                ),
                SizedBox(
                  width: 28,
                  child: Text(
                    '${value.value}',
                    textAlign: TextAlign.center,
                    style: AppTextStyle.size16MediumAppBlackText.copyWith(
                      color: AppColors.appPrimaryColor,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                _StepButton(
                  icon: Icons.add_rounded,
                  enabled: true,
                  onTap: () => controller.increment(value),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}

class _StepButton extends StatelessWidget {
  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;

  const _StepButton({
    required this.icon,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 40,
        height: 44,
        child: Icon(
          icon,
          size: 22,
          color: enabled ? AppColors.appTextDark : AppColors.hintColor,
        ),
      ),
    );
  }
}

class _PetsRow extends StatelessWidget {
  final HomeDetailsController controller;

  const _PetsRow({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.pets_outlined, size: 24, color: AppColors.iconGrey),
        const SizedBox(width: 14),
        Expanded(
          child: Text(
            'any_pets'.tr,
            style: AppTextStyle.size16MediumAppBlackText.copyWith(
              fontSize: 17,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Obx(
          () => Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.borderColor, width: 1.4),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _Segment(
                  label: 'no'.tr,
                  selected: !controller.hasPets.value,
                  onTap: () => controller.setPets(false),
                ),
                _Segment(
                  label: 'yes'.tr,
                  selected: controller.hasPets.value,
                  onTap: () => controller.setPets(true),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _Segment extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _Segment({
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
        width: 52,
        height: 38,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.appPrimarySoft : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? AppColors.appPrimaryColor : Colors.transparent,
            width: 1.4,
          ),
        ),
        child: Text(
          label,
          style: AppTextStyle.size16MediumAppBlackText.copyWith(
            color: selected ? AppColors.appPrimaryColor : AppColors.textMuted,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}

class _PetChoices extends StatelessWidget {
  final HomeDetailsController controller;

  const _PetChoices({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'select_your_pet'.tr,
            style: AppTextStyle.size16MediumAppBlackText.copyWith(
              color: AppColors.textMuted,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 12),
          Obx(() {
            final sel = controller.selectedPet.value;
            return Row(
              children: [
                for (int i = 0; i < HomeDetailsController.pets.length; i++) ...[
                  if (i > 0) const SizedBox(width: 10),
                  Expanded(
                    child: _PetChip(
                      label: HomeDetailsController.pets[i].tr,
                      selected: sel == HomeDetailsController.pets[i],
                      onTap: () =>
                          controller.selectPet(HomeDetailsController.pets[i]),
                    ),
                  ),
                ],
              ],
            );
          }),
        ],
      ),
    );
  }
}

class _PetChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _PetChip({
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
        padding: const EdgeInsets.symmetric(horizontal: 6),
        decoration: BoxDecoration(
          color: selected ? AppColors.appPrimarySoft : AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? AppColors.appPrimaryColor : AppColors.borderColor,
            width: selected ? 1.5 : 1.2,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.pets_rounded,
              size: 18,
              color: selected ? AppColors.appPrimaryColor : AppColors.iconGrey,
            ),
            const SizedBox(width: 6),
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  maxLines: 1,
                  style: AppTextStyle.size16MediumAppBlackText.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
