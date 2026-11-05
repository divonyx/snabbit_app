import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../reusability/shared/app_button.dart';
import '../../../../reusability/theme/app_colors.dart';
import '../../../../reusability/theme/app_textstyle.dart';
import '../controller/address_details_controller.dart';

class AddressDetailsView extends GetView<AddressDetailsController> {
  const AddressDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            _Header(controller: controller),
            if (controller.city.isNotEmpty) _CityBanner(city: controller.city),
            Expanded(
              child: GestureDetector(
                onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
                behavior: HitTestBehavior.translucent,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 22, 20, 24),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Field(
                        controller: controller.flatController,
                        label: 'flat_floor_no'.tr,
                        autofocus: true,
                        onChanged: (v) => controller.flat.value = v,
                      ),
                      const SizedBox(height: 16),
                      _Field(
                        controller: controller.buildingController,
                        label: 'building_tower_name'.tr,
                        onChanged: (v) => controller.building.value = v,
                      ),
                      const SizedBox(height: 16),
                      _AreaField(controller: controller),
                      const SizedBox(height: 28),
                      Text(
                        'save_as'.tr,
                        style: AppTextStyle.size18MediumAppBlackText.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 14),
                      _SaveAsChips(controller: controller),
                      Obx(
                        () => controller.saveAs.value == 'other'
                            ? Padding(
                                padding: const EdgeInsets.only(top: 14),
                                child: _Field(
                                  controller: controller.labelController,
                                  label: 'save_as'.tr,
                                  autofocus: true,
                                  onChanged: (v) => controller.label.value = v,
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
              child: Obx(
                () => AppButton(
                  text: 'confirm_details'.tr,
                  isDisabled: !controller.canConfirm,
                  onPressed: controller.onConfirm,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final AddressDetailsController controller;

  const _Header({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 16, 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
            onPressed: controller.onBack,
            icon: const Icon(Icons.arrow_back, color: AppColors.appTextDark),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'complete_details'.tr,
                    style: AppTextStyle.size22MediumAppBlackText.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'fill_address_details'.tr,
                    style: AppTextStyle.size16MediumAppBlackText.copyWith(
                      color: AppColors.textMuted,
                      fontWeight: FontWeight.w400,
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

class _CityBanner extends StatelessWidget {
  final String city;

  const _CityBanner({required this.city});

  @override
  Widget build(BuildContext context) {
    final base = AppTextStyle.size14MediumAppBlackText.copyWith(fontSize: 15);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFFE3EF), Color(0xFFFFF6FA)],
        ),
      ),
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: '5L+ ',
              style: base.copyWith(
                color: AppColors.appPrimaryColor,
                fontWeight: FontWeight.w700,
              ),
            ),
            TextSpan(text: 'houses_served_in'.tr, style: base),
            TextSpan(
              text: ' $city',
              style: base.copyWith(
                color: AppColors.appPrimaryColor,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

OutlineInputBorder _border(Color color, [double w = 1.5]) => OutlineInputBorder(
  borderRadius: BorderRadius.circular(18),
  borderSide: BorderSide(color: color, width: w),
);

/// Text field whose label sits inside, then floats onto the border on focus.
class _Field extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final bool autofocus;
  final ValueChanged<String> onChanged;

  const _Field({
    required this.controller,
    required this.label,
    required this.onChanged,
    this.autofocus = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      autofocus: autofocus,
      onChanged: onChanged,
      textCapitalization: TextCapitalization.sentences,
      cursorColor: AppColors.appPrimaryColor,
      style: AppTextStyle.size16MediumAppBlackText,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: AppTextStyle.size16MediumAppBlackText.copyWith(
          color: AppColors.textMuted,
          fontWeight: FontWeight.w400,
        ),
        floatingLabelStyle: AppTextStyle.size14RegularAppBlackText.copyWith(
          color: AppColors.textMuted,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 22,
        ),
        enabledBorder: _border(AppColors.borderColor),
        focusedBorder: _border(AppColors.appPrimaryColor),
      ),
    );
  }
}

/// Read-only address with a pencil (edit = go back to the map).
class _AreaField extends StatelessWidget {
  final AddressDetailsController controller;

  const _AreaField({required this.controller});

  @override
  Widget build(BuildContext context) {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: 'area'.tr,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        floatingLabelStyle: AppTextStyle.size14RegularAppBlackText.copyWith(
          color: AppColors.textMuted,
        ),
        contentPadding: const EdgeInsets.fromLTRB(18, 22, 8, 22),
        enabledBorder: _border(AppColors.borderColor),
        focusedBorder: _border(AppColors.borderColor),
        suffixIcon: IconButton(
          onPressed: controller.onEditArea,
          icon: const Icon(
            Icons.edit_outlined,
            color: AppColors.appPrimaryColor,
          ),
        ),
      ),
      child: Text(
        controller.address,
        style: AppTextStyle.size16MediumAppBlackText.copyWith(
          color: AppColors.textMuted,
          fontWeight: FontWeight.w400,
          height: 1.4,
        ),
      ),
    );
  }
}

class _SaveAsChips extends StatelessWidget {
  final AddressDetailsController controller;

  const _SaveAsChips({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final sel = controller.saveAs.value;
      return Row(
        children: [
          Expanded(
            child: _Chip(
              icon: Icons.home_rounded,
              label: 'home'.tr,
              selected: sel == 'home',
              onTap: () => controller.selectSaveAs('home'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _Chip(
              icon: Icons.people_alt_rounded,
              label: 'friends'.tr,
              selected: sel == 'friends',
              onTap: () => controller.selectSaveAs('friends'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _Chip(
              icon: Icons.location_on_rounded,
              label: 'other'.tr,
              selected: sel == 'other',
              onTap: () => controller.selectSaveAs('other'),
            ),
          ),
        ],
      );
    });
  }
}

class _Chip extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _Chip({
    required this.icon,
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
        decoration: BoxDecoration(
          color: selected ? AppColors.appPrimarySoft : AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? AppColors.appPrimaryColor : AppColors.borderColor,
            width: selected ? 1.5 : 1.2,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 22,
              color: selected ? AppColors.pinGradientEnd : AppColors.iconGrey,
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyle.size16MediumAppBlackText.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
