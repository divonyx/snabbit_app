import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../reusability/theme/app_colors.dart';
import '../../../../reusability/theme/app_textstyle.dart';
import '../controller/home_controller.dart';

/// Home for a serviceable location: rotating hero photo, white sheet with
/// "Book a House Help", promo cards, services and "Experts vetted".
class ServiceableHome extends StatelessWidget {
  final HomeController controller;

  const ServiceableHome({super.key, required this.controller});

  /// Where the white sheet starts (dp from the top of the screen).
  static const double _sheetTop = 305;
  static const double _headerH = 68;

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.of(context).padding.top;
    final viewportTop = topPad + _headerH;
    final spacer = (_sheetTop - viewportTop).clamp(0.0, 400.0);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Material(
        color: AppColors.white,
        child: Stack(
          children: [
            // Hero photo (stays behind while the sheet scrolls)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: _sheetTop + 50,
              child: const _HeroCarousel(),
            ),
            // Scrolling sheet, clipped with rounded top corners
            Positioned(
              top: viewportTop,
              left: 0,
              right: 0,
              bottom: 0,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(28),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: spacer),
                      Container(
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(28),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _BookSection(controller: controller),
                            const _Banners(),
                            const _ServicesSection(),
                            const _VettedSection(),
                            const _Footer(),
                            const SizedBox(height: 120),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Header on top of everything
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: SafeArea(
                bottom: false,
                child: _Header(controller: controller),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Header: label + "flat, building" (opens Saved Address) + gift button
// ---------------------------------------------------------------------------
class _Header extends StatelessWidget {
  final HomeController controller;

  const _Header({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
      child: Row(
        children: [
          Flexible(
            child: Align(
              alignment: Alignment.centerLeft,
              child: InkWell(
                onTap: () => showSavedAddressSheet(controller),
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
                                      color: Colors.white,
                                    ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Icon(
                              Icons.arrow_drop_down_rounded,
                              size: 28,
                              color: Colors.white,
                            ),
                          ],
                        ),
                        if (sub.isNotEmpty)
                          Text(
                            sub,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyle.size14RegularAppBlackText
                                .copyWith(color: Colors.white70),
                          ),
                      ],
                    );
                  }),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: controller.onReferNow,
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
                      color: Colors.white.withValues(alpha: 0.28),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Image.asset(
                        'assets/icons/giftbox.png',
                        width: 26,
                        height: 26,
                        color: Colors.white,
                        errorBuilder: (_, __, ___) => const Icon(
                          Icons.card_giftcard_rounded,
                          size: 26,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.successBg,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.successStrong.withValues(
                            alpha: 0.45,
                          ),
                        ),
                      ),
                      child: Text(
                        '₹200',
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
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Hero photo carousel (cross-fades). Photos: assets/images/home_hero_1.png ...
// ---------------------------------------------------------------------------
class _HeroSlide {
  final String asset;
  final String? caption;

  const _HeroSlide(this.asset, [this.caption]);
}

class _HeroCarousel extends StatefulWidget {
  const _HeroCarousel();

  @override
  State<_HeroCarousel> createState() => _HeroCarouselState();
}

class _HeroCarouselState extends State<_HeroCarousel> {
  static const _slides = [
    _HeroSlide('assets/images/home_hero_1.png'),
    _HeroSlide('assets/images/home_hero_2.png', 'one_expert_does_all'),
  ];

  int _index = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!mounted) return;
      setState(() => _index = (_index + 1) % _slides.length);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final slide = _slides[_index];
    return Stack(
      fit: StackFit.expand,
      children: [
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 700),
          child: SizedBox.expand(
            key: ValueKey(_index),
            child: Image.asset(
              slide.asset,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFF3E342B), Color(0xFF8C7B66)],
                  ),
                ),
              ),
            ),
          ),
        ),
        // darker top so the white header text is readable
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.center,
              colors: [Color(0x73000000), Color(0x00000000)],
            ),
          ),
        ),
        if (slide.caption != null)
          Align(
            alignment: const Alignment(0, -0.35),
            child: Text(
              slide.caption!.tr,
              textAlign: TextAlign.center,
              style: AppTextStyle.size24BoldAppBlackText.copyWith(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.w500,
                shadows: const [Shadow(blurRadius: 12, color: Colors.black45)],
              ),
            ),
          ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// "Book a House Help": Schedule + Instant
// ---------------------------------------------------------------------------
class _BookSection extends StatelessWidget {
  final HomeController controller;

  const _BookSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('book_house_help'.tr, style: _title),
          const SizedBox(height: 20),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  flex: 10,
                  child: _ScheduleCard(onTap: controller.onScheduleTap),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 19,
                  child: _InstantCard(onTap: controller.onInstantTap),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

TextStyle get _title => AppTextStyle.size24BoldAppBlackText.copyWith(
  fontSize: 22,
  fontWeight: FontWeight.w700,
);

class _ScheduleCard extends StatelessWidget {
  final VoidCallback onTap;

  const _ScheduleCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 108),
        padding: const EdgeInsets.fromLTRB(14, 14, 10, 12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFEFEFEF)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                color: AppColors.appPrimarySoft,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.access_time_filled_rounded,
                color: AppColors.appPrimaryColor,
                size: 26,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      'schedule'.tr,
                      style: AppTextStyle.size18MediumAppBlackText.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                const Icon(
                  Icons.chevron_right_rounded,
                  size: 20,
                  color: AppColors.iconGrey,
                ),
              ],
            ),
            const SizedBox(height: 2),
            Text(
              'pick_your_time'.tr,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyle.size14RegularAppBlackText.copyWith(
                color: AppColors.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InstantCard extends StatelessWidget {
  final VoidCallback onTap;

  const _InstantCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 108),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFFFC4DC)),
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            // faint map with 3 experts around a pin
            const Positioned.fill(child: _MiniMap()),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 14, 10, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: AppColors.appPrimaryColor,
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.bolt_rounded,
                          size: 20,
                          color: AppColors.appPrimaryColor,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '11 min', // TODO: ETA from API
                          style: AppTextStyle.size16MediumAppBlackText.copyWith(
                            color: AppColors.appPrimaryColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'instant'.tr,
                        style: AppTextStyle.size18MediumAppBlackText.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right_rounded,
                        size: 20,
                        color: AppColors.iconGrey,
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'from ₹59', // TODO: price from API
                    style: AppTextStyle.size14RegularAppBlackText.copyWith(
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniMap extends StatelessWidget {
  const _MiniMap();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final w = c.maxWidth;
        final h = c.maxHeight;
        return Stack(
          children: [
            Positioned.fill(child: CustomPaint(painter: _GridPainter())),
            // centre pin
            Positioned(
              left: w * 0.70 - 14,
              top: h * 0.45 - 14,
              child: Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.appPrimaryColor.withValues(alpha: 0.18),
                ),
                child: Center(
                  child: Container(
                    width: 12,
                    height: 12,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.appPrimaryColor,
                    ),
                  ),
                ),
              ),
            ),
            for (final p in const [
              Offset(0.84, 0.16),
              Offset(0.62, 0.74),
              Offset(0.92, 0.66),
            ])
              Positioned(
                left: w * p.dx - 10,
                top: h * p.dy - 10,
                child: const Icon(
                  Icons.person_pin_circle_rounded,
                  size: 22,
                  color: AppColors.pinGradientStart,
                ),
              ),
          ],
        );
      },
    );
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = const Color(0xFFEDEDED)
      ..strokeWidth = 5;
    for (double x = size.width * 0.45; x < size.width; x += 38) {
      canvas.drawLine(Offset(x, 0), Offset(x - 22, size.height), p);
    }
    for (double y = 18; y < size.height; y += 34) {
      canvas.drawLine(
        Offset(size.width * 0.4, y),
        Offset(size.width, y + 8),
        p,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ---------------------------------------------------------------------------
// Promo banners (swipe): "Introducing favorite" + "Starter Pack"
// All texts / prices are sample content. TODO: from API.
// ---------------------------------------------------------------------------
class _Banners extends StatefulWidget {
  const _Banners();

  @override
  State<_Banners> createState() => _BannersState();
}

class _BannersState extends State<_Banners> {
  final _page = PageController();
  int _index = 0;

  @override
  void dispose() {
    _page.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 24),
        SizedBox(
          height: 118,
          child: PageView(
            controller: _page,
            onPageChanged: (i) => setState(() => _index = i),
            children: const [_FavoriteCard(), _StarterPackCard()],
          ),
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (int i = 0; i < 2; i++)
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: i == _index
                      ? AppColors.appTextDark
                      : const Color(0xFFE3E3E3),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _FavoriteCard extends StatelessWidget {
  const _FavoriteCard();

  static const _brown = Color(0xFF9A5B13);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.fromLTRB(16, 12, 14, 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFFBE8BE)),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFF0CF), Color(0xFFFFF7E6)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'Introducing ',
                            style: AppTextStyle.size18MediumAppBlackText
                                .copyWith(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                          TextSpan(
                            text: 'favorite',
                            style: AppTextStyle.size18MediumAppBlackText
                                .copyWith(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                  fontStyle: FontStyle.italic,
                                  color: _brown,
                                ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Add 2 more experts to get started',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.size14RegularAppBlackText.copyWith(
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.chevron_right_rounded,
                  color: _brown,
                  size: 24,
                ),
              ),
            ],
          ),
          const Spacer(),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (int i = 0; i < 2; i++)
                Padding(
                  padding: const EdgeInsets.only(right: 4),
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: const BoxDecoration(
                      color: Color(0xFFD9D9D9),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.person_rounded,
                      size: 20,
                      color: Color(0xFF555555),
                    ),
                  ),
                ),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '0 of 2 added',
                    style: AppTextStyle.size16MediumAppBlackText.copyWith(
                      color: _brown,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      for (int i = 0; i < 2; i++)
                        Container(
                          width: 22,
                          height: 4,
                          margin: const EdgeInsets.only(left: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE5D5B5),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StarterPackCard extends StatelessWidget {
  const _StarterPackCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.fromLTRB(18, 12, 12, 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFFFD3E6)),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFE0EE), Color(0xFFFFF0F6)],
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Starter Pack',
                  style: AppTextStyle.size18MediumAppBlackText.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.appPrimaryColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Buy for ₹199 ',
                          style: AppTextStyle.size16SemiBoldWhiteText.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        TextSpan(
                          text: '₹897',
                          style: AppTextStyle.size14MediumAppBlackText.copyWith(
                            color: Colors.white70,
                            decoration: TextDecoration.lineThrough,
                            decorationColor: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: '60 min x 3 visits at ',
                        style: AppTextStyle.size14RegularAppBlackText.copyWith(
                          color: AppColors.textMuted,
                        ),
                      ),
                      TextSpan(
                        text: '₹67/visit',
                        style: AppTextStyle.size14MediumAppBlackText.copyWith(
                          color: AppColors.successStrong,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 112,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Image.asset(
                    'assets/images/starter_pack.png',
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => Container(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.appPrimaryColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'STARTER\nPACK',
                        textAlign: TextAlign.center,
                        style: AppTextStyle.size12RegularAppBlackText.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: const Color(0xFFE3E3E3)),
                  ),
                  child: Text(
                    'For 15 days',
                    style: AppTextStyle.size14RegularAppBlackText.copyWith(
                      color: AppColors.textMuted,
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

class _ServiceItem {
  final String title;
  final String asset;
  final Color color;

  const _ServiceItem(this.title, this.asset, this.color);
}

class _ServicesSection extends StatelessWidget {
  const _ServicesSection();

  static const _items = [
    _ServiceItem(
      'House Cleaning',
      'assets/images/everyday_cleaning.png',
      Color(0xFF9AA39B),
    ),
    _ServiceItem(
      'Dusting & Wiping',
      'assets/images/dusting.png',
      Color(0xFFB59B73),
    ),
    _ServiceItem(
      'Bathroom Cleaning',
      'assets/images/service_bathroom.png',
      Color(0xFF9FB0B8),
    ),
    _ServiceItem(
      'Wash, Fold & Arrange',
      'assets/images/service_laundry.png',
      Color(0xFFC2A67C),
    ),
    _ServiceItem(
      'Cleaning Dishes',
      'assets/images/service_dishes.png',
      Color(0xFF8E979F),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 32),
      padding: const EdgeInsets.only(top: 30, bottom: 34),
      color: const Color(0xFFEAF5F4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 26),
            child: Text('one_help'.tr, style: _title),
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 128,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 22),
              itemCount: _items.length,
              separatorBuilder: (_, __) => const SizedBox(width: 18),
              itemBuilder: (_, i) => _ServicePhotoCard(item: _items[i]),
            ),
          ),
        ],
      ),
    );
  }
}

class _ServicePhotoCard extends StatelessWidget {
  final _ServiceItem item;

  const _ServicePhotoCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: SizedBox(
        width: 207,
        child: Stack(
          fit: StackFit.expand,
          children: [
            ColoredBox(color: item.color),
            Image.asset(
              item.asset,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const SizedBox.shrink(),
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x00000000), Color(0x99000000)],
                  stops: [0.35, 1],
                ),
              ),
            ),
            Positioned(
              left: 16,
              right: 52,
              bottom: 14,
              child: Text(
                item.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyle.size18MediumAppBlackText.copyWith(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Positioned(
              right: 12,
              bottom: 12,
              child: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.3),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.chevron_right_rounded,
                  size: 22,
                  color: Colors.white,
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
// "Snabbit Expert vetted for quality": numbered steps (swipe sideways)
// Step texts are sample content. TODO: from API / design.
// ---------------------------------------------------------------------------
class _Step {
  final String number;
  final String accent;
  final String rest;
  final String asset;
  final IconData icon;

  const _Step(this.number, this.accent, this.rest, this.asset, this.icon);
}

class _VettedSection extends StatelessWidget {
  const _VettedSection();

  static const _steps = [
    _Step(
      '1',
      'Identity',
      'checked and verified',
      'assets/images/vetted_1.png',
      Icons.verified_user_rounded,
    ),
    _Step(
      '2',
      'Trained',
      'by Snabbit experts',
      'assets/images/vetted_2.png',
      Icons.school_rounded,
    ),
    _Step(
      '3',
      'Certified',
      'through an assessment',
      'assets/images/vetted_certificate.png',
      Icons.workspace_premium_rounded,
    ),
    _Step(
      '4',
      'Ready',
      'to go live on Snabbit',
      'assets/images/vetted_4.png',
      Icons.rocket_launch_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 36),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              'expert_vetted'.tr,
              style: AppTextStyle.size18MediumAppBlackText.copyWith(
                fontSize: 21,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 116,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _steps.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) => _StepCard(step: _steps[i]),
            ),
          ),
        ],
      ),
    );
  }
}

class _StepCard extends StatelessWidget {
  final _Step step;

  const _StepCard({required this.step});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 245,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            bottom: -6,
            child: Text(
              step.number,
              style: AppTextStyle.size28BoldAppBlackText.copyWith(
                fontSize: 120,
                height: 1,
                fontWeight: FontWeight.w800,
                color: const Color(0xFFEFEFF4),
              ),
            ),
          ),
          Positioned(
            left: 52,
            top: 0,
            bottom: 12,
            right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(18, 8, 8, 8),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFEAEAF0)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '${step.accent}\n',
                            style: AppTextStyle.size18MediumAppBlackText
                                .copyWith(
                                  fontSize: 19,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.appPrimaryColor,
                                ),
                          ),
                          TextSpan(
                            text: step.rest,
                            style: AppTextStyle.size18MediumAppBlackText
                                .copyWith(
                                  fontSize: 19,
                                  fontWeight: FontWeight.w500,
                                  height: 1.25,
                                ),
                          ),
                        ],
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 6),
                  SizedBox(
                    width: 64,
                    child: Image.asset(
                      step.asset,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => Icon(
                        step.icon,
                        size: 40,
                        color: AppColors.pinGradientEnd,
                      ),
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

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    const faded = Color(0xFFECECF1);
    return Padding(
      padding: const EdgeInsets.only(top: 64),
      child: Center(
        child: Column(
          children: [
            Text(
              'Snabbit',
              style: AppTextStyle.brandLogo(size: 72).copyWith(color: faded),
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'made_in_india'.tr,
                  style: AppTextStyle.size16MediumAppBlackText.copyWith(
                    color: faded,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(width: 6),
                const Icon(Icons.favorite_rounded, size: 18, color: faded),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Saved Address bottom sheet
// ---------------------------------------------------------------------------
void showSavedAddressSheet(HomeController controller) {
  Get.bottomSheet(
    _SavedAddressSheet(controller: controller),
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
  );
}

class _SavedAddressSheet extends StatelessWidget {
  final HomeController controller;

  const _SavedAddressSheet({required this.controller});

  @override
  Widget build(BuildContext context) {
    final maxH = MediaQuery.of(context).size.height * 0.75;
    return Container(
      constraints: BoxConstraints(maxHeight: maxH),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 28, 20, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'saved_address'.tr,
                      style: AppTextStyle.size24BoldAppBlackText.copyWith(
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: controller.onAddAddress,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: const Color(0xFFE6E6E6),
                          width: 1.5,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.add_rounded,
                            size: 20,
                            color: AppColors.iconGrey,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'add_address'.tr,
                            style: AppTextStyle.size16MediumAppBlackText
                                .copyWith(fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Flexible(
              child: Obx(() {
                final items = controller.savedAddresses.toList();
                final selected = controller.selectedAddressId.value;
                return ListView.builder(
                  shrinkWrap: true,
                  padding: const EdgeInsets.fromLTRB(22, 12, 18, 24),
                  itemCount: items.length,
                  itemBuilder: (_, i) => _AddressTile(
                    item: items[i],
                    selected: items[i]['id'] == selected,
                    onTap: () =>
                        controller.selectAddress(items[i]['id'].toString()),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

class _AddressTile extends StatelessWidget {
  final Map<String, dynamic> item;
  final bool selected;
  final VoidCallback onTap;

  const _AddressTile({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final address = (item['address'] ?? '').toString();
    final label = (item['label'] ?? '').toString();
    final flat = (item['flat'] ?? '').toString();
    final building = (item['building'] ?? '').toString();
    final details = [flat, building].where((e) => e.isNotEmpty).join(', ');
    final firstPart = address.split(',').first.trim();
    final title = label.isNotEmpty ? label : firstPart;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: AppColors.appPrimarySoft,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.location_on_rounded,
                color: AppColors.appPrimaryColor,
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyle.size18MediumAppBlackText.copyWith(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      if (selected) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.successSoft,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            'selected'.tr.toUpperCase(),
                            style: AppTextStyle.size12RegularAppBlackText
                                .copyWith(
                                  color: AppColors.successStrong,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.4,
                                ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  if (details.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      details,
                      style: AppTextStyle.size16MediumAppBlackText.copyWith(
                        color: AppColors.textMuted,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                  const SizedBox(height: 2),
                  Text(
                    address,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.size16MediumAppBlackText.copyWith(
                      color: AppColors.textMuted,
                      fontWeight: FontWeight.w400,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            // TODO: edit / delete menu (coming later)
            Container(
              width: 36,
              height: 36,
              margin: const EdgeInsets.only(top: 12),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFE6E6E6), width: 1.5),
              ),
              child: const Icon(
                Icons.more_horiz_rounded,
                size: 20,
                color: AppColors.appTextDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
