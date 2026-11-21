import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../reusability/theme/app_colors.dart';
import '../../../../reusability/theme/app_textstyle.dart';
import '../controller/select_location_controller.dart';

class SelectLocationView extends GetView<SelectLocationController> {
  const SelectLocationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _TopBar(controller: controller),
            const SizedBox(height: 22),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _SearchField(controller: controller),
            ),
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _Actions(controller: controller),
            ),
            const Divider(
              height: 1,
              indent: 20,
              endIndent: 20,
              color: AppColors.borderColor,
            ),
            Expanded(child: _Results(controller: controller)),
          ],
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  final SelectLocationController controller;

  const _TopBar({required this.controller});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Text(
            'select_location'.tr,
            style: AppTextStyle.size18MediumAppBlackText.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          // Back is only shown when there is a screen to go back to.
          if (controller.fromHome ||
              controller.forSearch ||
              controller.isEditing ||
              Navigator.canPop(context))
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                onPressed: controller.onBack,
                icon: const Icon(
                  Icons.arrow_back,
                  color: AppColors.appTextDark,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  final SelectLocationController controller;

  const _SearchField({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.appPrimaryColor, width: 1.5),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.search_rounded,
            size: 26,
            color: AppColors.hintColor,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: controller.searchController,
              focusNode: controller.searchFocus,
              autofocus: true,
              onChanged: controller.onSearchChanged,
              textInputAction: TextInputAction.search,
              cursorColor: AppColors.appPrimaryColor,
              style: AppTextStyle.size16MediumAppBlackText,
              decoration: InputDecoration(
                isDense: true,
                border: InputBorder.none,
                hintText: 'search_area_address'.tr,
                hintStyle: AppTextStyle.size16MediumAppBlackText.copyWith(
                  color: AppColors.hintColor,
                ),
              ),
            ),
          ),
          Obx(() {
            if (controller.isSearching.value) {
              return const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.appPrimaryColor,
                ),
              );
            }
            return ValueListenableBuilder<TextEditingValue>(
              valueListenable: controller.searchController,
              builder: (context, value, _) {
                if (value.text.isEmpty) return const SizedBox.shrink();
                return GestureDetector(
                  onTap: controller.clearSearch,
                  child: Container(
                    width: 30,
                    height: 30,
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
                );
              },
            );
          }),
        ],
      ),
    );
  }
}

class _Actions extends StatelessWidget {
  final SelectLocationController controller;

  const _Actions({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Expanded(
            child: _ActionItem(
              icon: Icons.my_location_rounded,
              color: AppColors.appPrimaryColor,
              label: 'current_location'.tr,
              onTap: controller.onCurrentLocation,
            ),
          ),
          Expanded(
            child: _ActionItem(
              icon: Icons.map_rounded,
              color: const Color(0xFF2FB36D),
              label: 'locate_on_map'.tr,
              onTap: controller.onLocateOnMap,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionItem extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final VoidCallback onTap;

  const _ActionItem({
    required this.icon,
    required this.color,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 26),
            const SizedBox(width: 10),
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

class _Results extends StatelessWidget {
  final SelectLocationController controller;

  const _Results({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final items = controller.results.toList();
      if (items.isEmpty) return const SizedBox.shrink();

      return ListView(
        padding: const EdgeInsets.fromLTRB(20, 22, 20, 24),
        children: [
          Text(
            'search_results'.tr,
            style: AppTextStyle.size16MediumAppBlackText.copyWith(
              color: AppColors.textMuted,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 10),
          for (int i = 0; i < items.length; i++) ...[
            if (i > 0) const Divider(height: 1, color: AppColors.borderColor),
            _ResultTile(
              place: items[i],
              onTap: () => controller.selectResult(items[i]),
            ),
          ],
        ],
      );
    });
  }
}

class _ResultTile extends StatelessWidget {
  final PlaceResult place;
  final VoidCallback onTap;

  const _ResultTile({required this.place, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: const Color(0xFFF7F7F7),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.location_on_rounded,
                color: AppColors.pinGradientEnd,
                size: 26,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    place.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.size16MediumAppBlackText.copyWith(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (place.subtitle.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      place.subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.size16MediumAppBlackText.copyWith(
                        color: AppColors.textMuted,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
