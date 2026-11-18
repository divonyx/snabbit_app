import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../reusability/theme/app_colors.dart';
import '../../../../reusability/theme/app_textstyle.dart';
import '../controller/home_controller.dart';
import 'serviceable_home_view.dart';
import 'what_is_included_sheet.dart';

/// Home tab. It lives inside DashboardView (which owns the bottom nav bar),
/// so it has no Scaffold of its own.
class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    // Serviceable + home details done -> "Book a House Help" home.
    // Otherwise (not live / skipped) -> the "We are live in" home.
    return Obx(
      () => controller.showServiceable.value
          ? ServiceableHome(controller: controller)
          : _LegacyHome(controller: controller),
    );
  }
}

class _LegacyHome extends StatelessWidget {
  final HomeController controller;

  const _LegacyHome({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _LocationHeader(controller: controller),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(
                      () => controller.isServiceable.value
                          ? const SizedBox.shrink()
                          : _NotLiveHero(controller: controller),
                    ),
                    const SizedBox(height: 40),
                    _ReferCard(controller: controller),
                    _LiveInSection(controller: controller),
                    const _ExpertsSection(),
                    const _TrustSection(),
                    // space for the floating bottom nav bar
                    const SizedBox(height: 130),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Header: "Location v"  (tap -> location screen)
// ---------------------------------------------------------------------------
class _LocationHeader extends StatelessWidget {
  final HomeController controller;

  const _LocationHeader({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
      child: Row(
        children: [
          Flexible(
            child: Align(
              alignment: Alignment.centerLeft,
              child: InkWell(
                onTap: controller.openLocation,
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Obx(() {
                    final title = controller.addressTitle.value;
                    final sub = controller.addressSubtitle.value;
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: Text(
                                title.isEmpty ? 'location'.tr : title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyle.size18MediumAppBlackText
                                    .copyWith(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w700,
                                    ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Icon(
                              Icons.arrow_drop_down_rounded,
                              size: 28,
                              color: AppColors.appTextDark,
                            ),
                          ],
                        ),
                        if (sub.isNotEmpty)
                          Text(
                            sub,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyle.size14RegularAppBlackText
                                .copyWith(color: AppColors.textMuted),
                          ),
                      ],
                    );
                  }),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          _GiftButton(onTap: controller.onReferNow),
        ],
      ),
    );
  }
}

/// Gift icon (top right) with the reward amount below. Opens Refer & Earn.
class _GiftButton extends StatelessWidget {
  final VoidCallback onTap;

  /// TODO: reward amount from API.
  static const String amount = '₹200';

  const _GiftButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 58,
        height: 70,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.topCenter,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFE6E6E6), width: 1.5),
              ),
              child: Center(
                child: Image.asset(
                  'assets/icons/giftbox.png',
                  width: 26,
                  height: 26,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => const Icon(
                    Icons.card_giftcard_rounded,
                    size: 26,
                    color: AppColors.appTextDark,
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.successBg,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.successStrong.withValues(alpha: 0.45),
                  ),
                ),
                child: Text(
                  amount,
                  style: AppTextStyle.size12RegularAppBlackText.copyWith(
                    color: AppColors.successStrong,
                    fontWeight: FontWeight.w700,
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

// ---------------------------------------------------------------------------
// Hero: "We're not live in your area yet" + Notify on launch
// ---------------------------------------------------------------------------
class _NotLiveHero extends StatelessWidget {
  final HomeController controller;

  const _NotLiveHero({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFFD9EA), Color(0xFFFFEBF4), AppColors.white],
          stops: [0, 0.55, 1],
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFFFEAF3),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppColors.appPrimaryColor.withValues(alpha: 0.3),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.bolt_rounded,
                  color: AppColors.appPrimaryColor,
                  size: 20,
                ),
                const SizedBox(width: 6),
                Text(
                  'fastest_home_service'.tr,
                  style: AppTextStyle.size14MediumAppBlackText.copyWith(
                    color: AppColors.appPrimaryColor,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'not_live_title'.tr,
              textAlign: TextAlign.center,
              style: AppTextStyle.size24BoldAppBlackText.copyWith(fontSize: 25),
            ),
          ),
          const SizedBox(height: 12),
          const _ExpertsIllustration(),
          const SizedBox(height: 4),
          _NotifyButton(controller: controller),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

/// Put the 3-experts photo at assets/images/home_experts.png.
/// Until then a simple placeholder is drawn.
class _ExpertsIllustration extends StatelessWidget {
  const _ExpertsIllustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 240,
      width: double.infinity,
      child: Image.asset(
        'assets/images/home_experts.jpeg',
        fit: BoxFit.contain,
        alignment: Alignment.bottomCenter,
        errorBuilder: (_, __, ___) => const _ExpertsFallback(),
      ),
    );
  }
}

class _ExpertsFallback extends StatelessWidget {
  const _ExpertsFallback();

  @override
  Widget build(BuildContext context) {
    const heights = [90.0, 140.0, 110.0, 170.0, 120.0, 150.0, 100.0];
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        Positioned.fill(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (final h in heights)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: Container(
                      height: h,
                      decoration: BoxDecoration(
                        color: AppColors.appPrimaryColor.withValues(
                          alpha: 0.12,
                        ),
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(4),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: const [
              _Avatar(size: 84),
              SizedBox(width: 10),
              _Avatar(size: 108),
              SizedBox(width: 10),
              _Avatar(size: 84),
            ],
          ),
        ),
      ],
    );
  }
}

class _Avatar extends StatelessWidget {
  final double size;

  const _Avatar({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFF63A5), Color(0xFFF5137A)],
        ),
      ),
      child: Icon(Icons.person_rounded, color: Colors.white, size: size * 0.65),
    );
  }
}

/// Pink "Notify on launch"  ->  grey "✓ You'll be notified"
class _NotifyButton extends StatelessWidget {
  final HomeController controller;

  const _NotifyButton({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final done = controller.isNotified.value;
      return GestureDetector(
        onTap: controller.onNotify,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 210,
          height: 48,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: done ? const Color(0xFFEDEDED) : AppColors.appPrimaryColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (done) ...[
                const Icon(
                  Icons.check_rounded,
                  size: 22,
                  color: AppColors.textMuted,
                ),
                const SizedBox(width: 10),
              ],
              Text(
                (done ? 'youll_be_notified' : 'notify_on_launch').tr,
                style: AppTextStyle.size16MediumAppBlackText.copyWith(
                  fontSize: 17,
                  color: done ? AppColors.textMuted : AppColors.white,
                  fontWeight: done ? FontWeight.w500 : FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}

// ---------------------------------------------------------------------------
// Refer a friend card
// ---------------------------------------------------------------------------
class _ReferCard extends StatelessWidget {
  final HomeController controller;

  const _ReferCard({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 21),
      constraints: const BoxConstraints(minHeight: 123),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.appPrimaryColor.withValues(alpha: 0.12),
        ),
        gradient: const LinearGradient(
          colors: [Color(0xFFFFD3E6), Color(0xFFFFEEF5), Color(0xFFFFE3F0)],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            width: 140,
            child: Image.asset(
              'assets/images/refer_hero.png',
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => const _ReferArtFallback(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 16, 115, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'refer_title'.tr,
                    maxLines: 1,
                    style: AppTextStyle.size18MediumAppBlackText.copyWith(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'refer_sub'.tr,
                  maxLines: 2,
                  style: AppTextStyle.size14RegularAppBlackText.copyWith(
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 14),
                GestureDetector(
                  onTap: controller.onReferNow,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.appPrimaryColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'refer_now'.tr,
                      style: AppTextStyle.size14MediumAppBlackText.copyWith(
                        color: AppColors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Placeholder for assets/images/refer_phones.png
class _ReferArtFallback extends StatelessWidget {
  const _ReferArtFallback();

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Transform.rotate(
          angle: -0.25,
          child: const Icon(
            Icons.phone_iphone_rounded,
            size: 74,
            color: AppColors.appPrimaryColor,
          ),
        ),
        Positioned(
          right: 6,
          bottom: 14,
          child: Transform.rotate(
            angle: 0.25,
            child: const Icon(
              Icons.phone_iphone_rounded,
              size: 62,
              color: AppColors.appTextDark,
            ),
          ),
        ),
        const Positioned(top: 18, left: 10, child: _Coin()),
        const Positioned(top: 30, right: 6, child: _Coin()),
      ],
    );
  }
}

class _Coin extends StatelessWidget {
  const _Coin();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 14,
      height: 14,
      decoration: const BoxDecoration(
        color: Color(0xFFFFC83D),
        shape: BoxShape.circle,
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// "We are live in": cities (scroll left/right) + areas of the selected city
// ---------------------------------------------------------------------------
class _LiveInSection extends StatelessWidget {
  final HomeController controller;

  const _LiveInSection({required this.controller});

  static const double _cityCard = 105;
  static const double _chipW = 125;
  static const double _chipH = 40;
  static const double _chipGapV = 12;
  static const double _chipGapH = 18;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 40),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Text('we_are_live_in'.tr, style: _sectionTitle),
        ),
        const SizedBox(height: 16),

        // ---- cities (horizontal) ----
        SizedBox(
          height: _cityCard,
          child: Obx(() {
            final selected = controller.selectedCity.value;
            return ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 21),
              itemCount: HomeController.cities.length,
              separatorBuilder: (_, __) => const SizedBox(width: 13),
              itemBuilder: (context, i) => _CityCard(
                city: HomeController.cities[i],
                size: _cityCard,
                selected: i == selected,
                onTap: () => controller.selectCity(i),
              ),
            );
          }),
        ),
        const SizedBox(height: 24),

        // ---- areas of the selected city (3 rows, scrolls horizontally) ----
        SizedBox(
          height: _chipH * 3 + _chipGapV * 2,
          child: Obx(() {
            final city = controller.currentCity;
            final columns = (city.areas.length / 3).ceil();
            return ListView.builder(
              key: ValueKey(city.name), // resets scroll when city changes
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 21),
              itemCount: columns,
              itemBuilder: (context, col) {
                final items = <String>[
                  for (int r = 0; r < 3; r++)
                    if (col * 3 + r < city.areas.length)
                      city.areas[col * 3 + r],
                ];
                return Padding(
                  padding: const EdgeInsets.only(right: _chipGapH),
                  child: Column(
                    children: [
                      for (int r = 0; r < items.length; r++) ...[
                        if (r > 0) const SizedBox(height: _chipGapV),
                        _AreaChip(
                          label: items[r],
                          width: _chipW,
                          height: _chipH,
                        ),
                      ],
                    ],
                  ),
                );
              },
            );
          }),
        ),
      ],
    );
  }
}

TextStyle get _sectionTitle => AppTextStyle.size24BoldAppBlackText.copyWith(
  fontSize: 22,
  fontWeight: FontWeight.w700,
);

class _CityCard extends StatelessWidget {
  final HomeCity city;
  final double size;
  final bool selected;
  final VoidCallback onTap;

  const _CityCard({
    required this.city,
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
        width: size,
        height: size,
        padding: const EdgeInsets.fromLTRB(8, 12, 8, 8),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? AppColors.appPrimaryColor : AppColors.borderColor,
            width: selected ? 2 : 1.5,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: Image.asset(
                city.asset,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => Icon(
                  city.icon,
                  size: 52,
                  color: AppColors.appPrimaryColor.withValues(alpha: 0.85),
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              city.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyle.size14MediumAppBlackText.copyWith(
                fontSize: 14,
                color: const Color(0xFF5A5A5A),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AreaChip extends StatelessWidget {
  final String label;
  final double width;
  final double height;

  const _AreaChip({
    required this.label,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const Color(0xFFF7F7F7),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTextStyle.size16MediumAppBlackText.copyWith(
          color: const Color(0xFF3F3F3F),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// "One Expert who can do it all" (3 x 2 grid)
// ---------------------------------------------------------------------------
class _Service {
  final String title;
  final String asset;
  final IconData icon;
  final List<Color> colors;

  const _Service(this.title, this.asset, this.icon, this.colors);
}

class _ExpertsSection extends StatelessWidget {
  const _ExpertsSection();

  static const _services = [
    _Service(
      'House Cleaning',
      'assets/images/everyday_cleaning.png',
      Icons.cleaning_services_rounded,
      [Color(0xFFE9ECEE), Color(0xFFA5ADB3)],
    ),
    _Service(
      'Dusting & Wiping',
      'assets/images/dusting.png',
      Icons.cleaning_services_outlined,
      [Color(0xFFF1EDE6), Color(0xFFB9AE9C)],
    ),
    _Service(
      'Bathroom Cleaning',
      'assets/images/service_bathroom.png',
      Icons.bathtub_rounded,
      [Color(0xFFEFF3F5), Color(0xFFB8C4CC)],
    ),
    _Service(
      'Wash, Fold & Arrange',
      'assets/images/service_laundry.png',
      Icons.local_laundry_service_rounded,
      [Color(0xFFF3E9D9), Color(0xFFC9AE86)],
    ),
    _Service(
      'Cleaning Dishes',
      'assets/images/service_dishes.png',
      Icons.wash_rounded,
      [Color(0xFFE6E9EC), Color(0xFF9AA3AB)],
    ),
    _Service(
      'And many more',
      'assets/images/service_more.png',
      Icons.more_horiz_rounded,
      [Color(0xFFEDEFF1), Color(0xFFA9B1B8)],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 40),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Text('one_expert'.tr, style: _sectionTitle),
        ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            children: [
              for (int row = 0; row < 2; row++) ...[
                if (row > 0) const SizedBox(height: 28),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (int c = 0; c < 3; c++) ...[
                      if (c > 0) const SizedBox(width: 24),
                      Expanded(
                        child: _ServiceCell(
                          item: _services[row * 3 + c],
                          onTap: () => showWhatIsIncludedSheet(
                            context,
                            initialIndex: row * 3 + c,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _ServiceCell extends StatelessWidget {
  final _Service item;
  final VoidCallback? onTap;

  const _ServiceCell({required this.item, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: item.colors,
                      ),
                    ),
                    child: Icon(
                      item.icon,
                      size: 40,
                      color: Colors.white.withValues(alpha: 0.6),
                    ),
                  ),
                  Image.asset(
                    item.asset,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            item.title,
            textAlign: TextAlign.center,
            maxLines: 2,
            style: AppTextStyle.size16MediumAppBlackText.copyWith(
              fontWeight: FontWeight.w400,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// "Experts Vetted for Quality"
// ---------------------------------------------------------------------------
class _TrustSection extends StatelessWidget {
  const _TrustSection();

  static const _gold = Color(0xFFF2B72B);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 40),
      padding: const EdgeInsets.fromLTRB(16, 56, 16, 56),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.white, Color(0xFFF7F3EA), AppColors.white],
          stops: [0, 0.4, 1],
        ),
      ),
      child: Column(
        children: [
          const _GoldSeal(),
          const SizedBox(height: 30),
          Text(
            'experts_vetted'.tr,
            textAlign: TextAlign.center,
            style: AppTextStyle.size24BoldAppBlackText.copyWith(
              fontSize: 20,
              color: const Color(0xFF3A3A3A),
            ),
          ),
          const SizedBox(height: 44),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _TrustItem(
                  label: 'top_rated_experts'.tr,
                  icon: const Stack(
                    alignment: Alignment.center,
                    children: [
                      Icon(Icons.bookmark_rounded, size: 40, color: _gold),
                      Padding(
                        padding: EdgeInsets.only(bottom: 4),
                        child: Icon(
                          Icons.star_rounded,
                          size: 18,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: _TrustItem(
                  label: 'professionally_trained'.tr,
                  icon: const Icon(
                    Icons.card_membership_rounded,
                    size: 40,
                    color: _gold,
                  ),
                ),
              ),
              Expanded(
                child: _TrustItem(
                  label: 'background_verified'.tr,
                  icon: const Stack(
                    alignment: Alignment.center,
                    children: [
                      Icon(Icons.shield_rounded, size: 40, color: _gold),
                      Icon(Icons.person_rounded, size: 18, color: Colors.white),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TrustItem extends StatelessWidget {
  final String label;
  final Widget icon;

  const _TrustItem({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 40, child: icon),
        const SizedBox(height: 14),
        Text(
          label,
          textAlign: TextAlign.center,
          style: AppTextStyle.size14MediumAppBlackText.copyWith(
            fontWeight: FontWeight.w400,
            color: const Color(0xFF3A3A3A),
          ),
        ),
      ],
    );
  }
}

class _GoldSeal extends StatelessWidget {
  const _GoldSeal();

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/trust_seal.png',
      width: 124,
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) => Container(
        width: 124,
        height: 124,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const RadialGradient(
            center: Alignment(-0.3, -0.3),
            colors: [Color(0xFFFBE38A), Color(0xFFE3B02F), Color(0xFFC48A12)],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 18,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Center(
          child: Container(
            width: 92,
            height: 92,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFF6D36A), width: 3),
            ),
            child: Text(
              'Snabbit',
              style: AppTextStyle.brandLogo(
                size: 20,
              ).copyWith(color: const Color(0xFFB8860B), letterSpacing: -0.5),
            ),
          ),
        ),
      ),
    );
  }
}
