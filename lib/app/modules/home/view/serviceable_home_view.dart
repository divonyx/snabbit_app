import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../reusability/shared/app_button.dart';
import '../../../../reusability/theme/app_colors.dart';
import '../../../../reusability/theme/app_textstyle.dart';
import '../../../../reusability/utils/utils.dart';
import '../controller/home_controller.dart';
import 'favorite_view.dart';
import 'instant_sheet.dart';
import 'many_more_sheet.dart';
import 'one_time_offer_sheet.dart';
import 'schedule_sheet.dart';
import '../../../routes/app_pages.dart';

class ServiceableHome extends StatelessWidget {
  final HomeController controller;

  const ServiceableHome({super.key, required this.controller});

  static const double _sheetTop = 305;
  static const double _headerH = 68;

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (context.mounted) {
        controller.checkAndShowOneTimeOffer(context);
      }
    });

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
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: _sheetTop + 50,
              child: const _HeroCarousel(),
            ),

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
    _HeroSlide('assets/images/kitchen.png', 'One Expert that does it all'),
    _HeroSlide(
      'assets/images/service_laundry.png',
      'One Expert that does it all',
    ),
    _HeroSlide(
      'assets/images/service_dishes.png',
      'One Expert that does it all',
    ),
    _HeroSlide('assets/images/dusting.png', 'One Expert that does it all'),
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
              slide.caption!,
              textAlign: TextAlign.center,
              style: GoogleFonts.plusJakartaSans(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.w600,
                shadows: const [Shadow(blurRadius: 12, color: Colors.black45)],
              ),
            ),
          ),
      ],
    );
  }
}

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
                  child: _ScheduleCard(onTap: () => showScheduleSheet(context)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 19,
                  child: _InstantCard(onTap: () => showInstantSheet(context)),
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
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: const BoxDecoration(
                color: Color(0xFFFFF0F6),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.access_time_filled_rounded,
                color: AppColors.appPrimaryColor,
                size: 22,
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
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF1E1E1E),
                      ),
                    ),
                  ),
                ),
                const Icon(
                  Icons.chevron_right_rounded,
                  size: 20,
                  color: Color(0xFF71717A),
                ),
              ],
            ),
            const SizedBox(height: 2),
            Text(
              'from 2:45 PM',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 13,
                color: const Color(0xFF71717A),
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
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            const Positioned.fill(child: _MiniMap()),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 14, 10, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF0F6),
                      borderRadius: BorderRadius.circular(16),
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
                          size: 18,
                          color: AppColors.appPrimaryColor,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '8 min',
                          style: GoogleFonts.plusJakartaSans(
                            color: AppColors.appPrimaryColor,
                            fontWeight: FontWeight.w700,
                            fontSize: 13.5,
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
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF1E1E1E),
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right_rounded,
                        size: 20,
                        color: Color(0xFF71717A),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'from ₹99/h',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 13,
                      color: const Color(0xFF71717A),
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
        return CustomPaint(
          size: Size(c.maxWidth, c.maxHeight),
          painter: _CityStreetPainter(),
        );
      },
    );
  }
}

class _CityStreetPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final roadPaint = Paint()
      ..color = const Color(0xFFF1F3F5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final roadBorderPaint = Paint()
      ..color = const Color(0xFFE5E7EB)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 16
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path1 = Path()
      ..moveTo(w * 0.42, -10)
      ..lineTo(w * 0.76, h + 10);

    final path2 = Path()
      ..moveTo(w * 0.68, -10)
      ..lineTo(w * 1.05, h * 0.85);

    final crossPath1 = Path()
      ..moveTo(w * 0.35, h * 0.45)
      ..lineTo(w + 10, h * 0.12);

    final crossPath2 = Path()
      ..moveTo(w * 0.48, h * 0.88)
      ..lineTo(w + 10, h * 0.52);

    for (final p in [path1, path2, crossPath1, crossPath2]) {
      canvas.drawPath(p, roadBorderPaint);
    }
    for (final p in [path1, path2, crossPath1, crossPath2]) {
      canvas.drawPath(p, roadPaint);
    }

    final centerPin = Offset(w * 0.72, h * 0.46);
    final haloPaint = Paint()
      ..color = AppColors.appPrimaryColor.withOpacity(0.18)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(centerPin, 13, haloPaint);

    final innerHaloPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(centerPin, 7, innerHaloPaint);

    final centerDotPaint = Paint()
      ..color = AppColors.appPrimaryColor
      ..style = PaintingStyle.fill;
    canvas.drawCircle(centerPin, 4.5, centerDotPaint);

    _drawScooterRider(canvas, Offset(w * 0.84, h * 0.18), -0.3);
    _drawScooterRider(canvas, Offset(w * 0.62, h * 0.76), 0.4);
    _drawScooterRider(canvas, Offset(w * 0.92, h * 0.66), -0.6);
  }

  void _drawScooterRider(Canvas canvas, Offset pos, double angle) {
    canvas.save();
    canvas.translate(pos.dx, pos.dy);
    canvas.rotate(angle);

    final pinkPaint = Paint()
      ..color = AppColors.appPrimaryColor
      ..style = PaintingStyle.fill;

    final darkPaint = Paint()
      ..color = const Color(0xFF1E293B)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(const Offset(-6, 4), 2.2, darkPaint);
    canvas.drawCircle(const Offset(6, 4), 2.2, darkPaint);

    final chassisPath = Path()
      ..moveTo(-6, 3)
      ..lineTo(2, 3)
      ..lineTo(5, -1)
      ..lineTo(4, -4);
    final chassisPaint = Paint()
      ..color = AppColors.appPrimaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(chassisPath, chassisPaint);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: const Offset(-1, -1), width: 5.5, height: 6),
        const Radius.circular(2),
      ),
      pinkPaint,
    );

    canvas.drawCircle(const Offset(-1, -6), 3.2, pinkPaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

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
          height: 138,
          child: PageView(
            controller: _page,
            onPageChanged: (i) => setState(() => _index = i),
            children: const [_StarterPackCard(), _FavoriteCard()],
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

  static const _brown = Color(0xFF8A5C28);

  void _openFavoriteView(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const FavoriteView()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _openFavoriteView(context),
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.fromLTRB(16, 12, 14, 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          // border: Border.all(color: const Color(0xFFFBE8CD)),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFFFF9ED), Color(0xFFFFFCF8)],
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
                              text: '${'introducing'.tr} ',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF1E1E1E),
                              ),
                            ),
                            TextSpan(
                              text: 'favorite',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 18,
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
                        'add_experts_started'.tr,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12.5,
                          color: const Color(0xFF78716C),
                        ),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () => _openFavoriteView(context),
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x10000000),
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.chevron_right_rounded,
                      color: _brown,
                      size: 22,
                    ),
                  ),
                ),
              ],
            ),
            const Spacer(),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Image.asset(
                  'assets/icons/persons_my_bookings.png',
                  height: 28,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => Image.asset(
                    'assets/icons/Persons_my_bookings.png',
                    height: 28,
                    fit: BoxFit.contain,
                  ),
                ),
                const Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '0 of 2 added',
                      style: GoogleFonts.plusJakartaSans(
                        color: _brown,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        for (int i = 0; i < 2; i++)
                          Container(
                            width: 18,
                            height: 3.5,
                            margin: const EdgeInsets.only(left: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE7D8C0),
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
      ),
    );
  }
}

class _StarterPackCard extends StatefulWidget {
  const _StarterPackCard();

  @override
  State<_StarterPackCard> createState() => _StarterPackCardState();
}

class _StarterPackCardState extends State<_StarterPackCard> {
  Timer? _timer;
  String _timeLeft = 'Ends in 24 : 00 : 00';
  late final int _expiryMs;

  @override
  void initState() {
    super.initState();
    _initExpiry();
    _updateRemainingTime();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) {
        _updateRemainingTime();
      }
    });
  }

  void _initExpiry() {
    final storedExpiry = Utils().getBox('starter_pack_expiry');
    if (storedExpiry is int && storedExpiry > 0) {
      _expiryMs = storedExpiry;
    } else if (storedExpiry != null &&
        int.tryParse(storedExpiry.toString()) != null) {
      _expiryMs = int.parse(storedExpiry.toString());
    } else {
      final newExpiry = DateTime.now()
          .add(const Duration(hours: 24))
          .millisecondsSinceEpoch;
      Utils().setBox('starter_pack_expiry', newExpiry);
      _expiryMs = newExpiry;
    }
  }

  void _updateRemainingTime() {
    final now = DateTime.now().millisecondsSinceEpoch;
    final remainingMs = _expiryMs - now;

    if (remainingMs <= 0) {
      if (_timeLeft != 'Ends in 00 : 00 : 00') {
        setState(() => _timeLeft = 'Ends in 00 : 00 : 00');
      }
      return;
    }

    final duration = Duration(milliseconds: remainingMs);
    final hours = duration.inHours.toString().padLeft(2, '0');
    final minutes = (duration.inMinutes % 60).toString().padLeft(2, '0');
    final seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');
    final formatted = 'Ends in $hours : $minutes : $seconds';

    if (_timeLeft != formatted) {
      setState(() => _timeLeft = formatted);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => showOneTimeOfferSheet(context),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF0F5),
          borderRadius: BorderRadius.circular(18),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 25, 8, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'starter_pack'.tr,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF1E1E1E),
                            ),
                          ),
                          const SizedBox(height: 5),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 5.5,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.appPrimaryColor,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'Buy for ₹99 ',
                                    style: AppTextStyle.size16SemiBoldWhiteText
                                        .copyWith(fontWeight: FontWeight.w600),
                                  ),
                                  TextSpan(
                                    text: '₹598',
                                    style: AppTextStyle.size14MediumAppBlackText
                                        .copyWith(
                                          color: Colors.white70,
                                          decoration:
                                              TextDecoration.lineThrough,
                                          decorationColor: Colors.white70,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: '60 min x 2 visits at ',
                                  style: AppTextStyle.size14RegularAppBlackText
                                      .copyWith(
                                        color: AppColors.textMuted,
                                        fontSize: 12,
                                      ),
                                ),
                                TextSpan(
                                  text: '₹50/visit',
                                  style: AppTextStyle.size14MediumAppBlackText
                                      .copyWith(
                                        color: AppColors.successStrong,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 12,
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
                    const SizedBox(width: 4),
                    SizedBox(
                      width: 142,
                      height: 98,
                      child: Image.asset(
                        'assets/images/starter_pack_offer.png',
                        fit: BoxFit.contain,
                        alignment: Alignment.centerRight,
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
                            style: AppTextStyle.size12RegularAppBlackText
                                .copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Positioned(
                top: 0,
                left: 18,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 3,
                  ),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(8),
                      bottomRight: Radius.circular(8),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 14,
                        height: 14,
                        decoration: const BoxDecoration(
                          color: AppColors.appPrimaryColor,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.access_time_filled_rounded,
                          size: 9.5,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        _timeLeft,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: AppColors.appPrimaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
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
      color: const Color(0xFFF4FAF9),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 26),
            child: Text(
              'one_help'.tr,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1E1E1E),
              ),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 150,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 22),
              itemCount: _items.length + 1,
              separatorBuilder: (_, __) => const SizedBox(width: 18),
              itemBuilder: (context, i) {
                if (i < _items.length) {
                  return _ServicePhotoCard(
                    item: _items[i],
                    onTap: () => showManyMoreSheet(context),
                  );
                }
                return _ManyMoreCard(onTap: () => showManyMoreSheet(context));
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ManyMoreCard extends StatelessWidget {
  final VoidCallback onTap;

  const _ManyMoreCard({required this.onTap});

  static const _tiles = [
    'assets/images/dusting.png',
    'assets/images/kitchen.png',
    'assets/images/home_care.png',
    'assets/images/laundry.png',
  ];

  Widget _tile(String asset) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),
        clipBehavior: Clip.antiAlias,
        child: Image.asset(
          asset,
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
          errorBuilder: (_, __, ___) =>
              const ColoredBox(color: Color(0xFFF1F3F5)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 207,
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFE5E7EB)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _tile(_tiles[0]),
                        const SizedBox(width: 6),
                        _tile(_tiles[1]),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _tile(_tiles[2]),
                        const SizedBox(width: 6),
                        _tile(_tiles[3]),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'many_more'.tr,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.appPrimaryColor,
                  ),
                ),
                const SizedBox(width: 2),
                const Icon(
                  Icons.chevron_right_rounded,
                  size: 18,
                  color: AppColors.appPrimaryColor,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ServicePhotoCard extends StatelessWidget {
  final _ServiceItem item;
  final VoidCallback onTap;

  const _ServicePhotoCard({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: SizedBox(
          width: 215,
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
                    colors: [
                      Color(0x00000000),
                      Color(0x33000000),
                      Color(0xB3000000),
                    ],
                    stops: [0.3, 0.65, 1],
                  ),
                ),
              ),
              Positioned(
                left: 14,
                right: 14,
                bottom: 12,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.plusJakartaSans(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.35),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.chevron_right_rounded,
                        size: 18,
                        color: Colors.white,
                      ),
                    ),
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

class _StepModel {
  final String number;
  final String line1;
  final String line2;
  final String line3;
  final bool isPinkLine3;
  final Widget graphic;

  const _StepModel({
    required this.number,
    required this.line1,
    required this.line2,
    required this.line3,
    required this.isPinkLine3,
    required this.graphic,
  });
}

class _VettedSection extends StatefulWidget {
  const _VettedSection();

  @override
  State<_VettedSection> createState() => _VettedSectionState();
}

class _VettedSectionState extends State<_VettedSection> {
  late final ScrollController _scrollController;
  Timer? _timer;
  int _currentIndex = 0;

  static const _steps = [
    _StepModel(
      number: '1',
      line1: '100% verified',
      line2: 'during',
      line3: 'onboarding',
      isPinkLine3: false,
      graphic: _IdVerificationGraphic(),
    ),
    _StepModel(
      number: '2',
      line1: 'Trained and',
      line2: 'groomed by',
      line3: 'professionals',
      isPinkLine3: true,
      graphic: _TrainedExpertsGraphic(),
    ),
    _StepModel(
      number: '3',
      line1: 'Certified',
      line2: 'through an',
      line3: 'assessment',
      isPinkLine3: false,
      graphic: _CertificateGraphic(),
    ),
    _StepModel(
      number: '4',
      line1: 'Ready to',
      line2: 'go live on',
      line3: 'Snabbit',
      isPinkLine3: true,
      graphic: _NamastePartnerGraphic(),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(milliseconds: 2500), (_) {
      if (!mounted || !_scrollController.hasClients) return;
      _currentIndex = (_currentIndex + 1) % _steps.length;
      const double itemExtent = 286.0;
      final double target = _currentIndex * itemExtent;
      _scrollController.animateTo(
        target.clamp(0.0, _scrollController.position.maxScrollExtent),
        duration: const Duration(milliseconds: 650),
        curve: Curves.easeInOutCubic,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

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
              style: GoogleFonts.plusJakartaSans(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1E1E1E),
              ),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 118,
            child: ListView.separated(
              controller: _scrollController,
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _steps.length,
              separatorBuilder: (_, __) => const SizedBox(width: 14),
              itemBuilder: (_, i) => _StepCard(step: _steps[i]),
            ),
          ),
        ],
      ),
    );
  }
}

class _StepCard extends StatelessWidget {
  final _StepModel step;

  const _StepCard({required this.step});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 272,
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          Positioned(
            left: step.number == '1' ? 12 : 2,
            bottom: 4,
            child: Text(
              step.number,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 78,
                height: 1,
                fontWeight: FontWeight.w800,
                color: const Color(0xFFE2E8F0),
              ),
            ),
          ),

          Positioned(
            left: 36,
            top: 0,
            bottom: 4,
            right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFEAEAF0)),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x0A000000),
                    blurRadius: 8,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        children: step.isPinkLine3
                            ? [
                                TextSpan(
                                  text: '${step.line1}\n${step.line2}\n',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xFF1E1E1E),
                                    height: 1.25,
                                  ),
                                ),
                                TextSpan(
                                  text: step.line3,
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.appPrimaryColor,
                                    height: 1.25,
                                  ),
                                ),
                              ]
                            : [
                                TextSpan(
                                  text: '${step.line1}\n',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.appPrimaryColor,
                                    height: 1.25,
                                  ),
                                ),
                                TextSpan(
                                  text: '${step.line2}\n${step.line3}',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xFF1E1E1E),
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
                  SizedBox(width: 90, height: 82, child: step.graphic),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _IdVerificationGraphic extends StatelessWidget {
  const _IdVerificationGraphic();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 90,
      height: 82,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: 2,
            left: 0,
            right: 12,
            height: 48,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                gradient: const LinearGradient(
                  colors: [Color(0xFF5BA4E6), Color(0xFF3888D8)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x18000000),
                    blurRadius: 4,
                    offset: Offset(0, 1),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 14,
                    height: 18,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(2),
                    ),
                    child: const Icon(
                      Icons.account_balance_rounded,
                      size: 10,
                      color: Color(0xFF1E5BB0),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 2.5,
                          width: 28,
                          color: Colors.white70,
                        ),
                        const SizedBox(height: 3),
                        Container(height: 2, width: 36, color: Colors.white54),
                        const SizedBox(height: 2.5),
                        Container(height: 2, width: 22, color: Colors.white54),
                      ],
                    ),
                  ),
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(1.5),
                    ),
                    child: const Icon(
                      Icons.qr_code_2_rounded,
                      size: 11,
                      color: Color(0xFF1E5BB0),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            bottom: 4,
            right: 0,
            left: 14,
            height: 52,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: const Color(0xFFE2E8F0)),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x20000000),
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    height: 9,
                    decoration: const BoxDecoration(
                      color: Color(0xFF0F766E),
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(5),
                      ),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'SNABBIT ID',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 5,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            letterSpacing: 0.3,
                          ),
                        ),
                        Container(
                          width: 4,
                          height: 4,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(4, 3, 4, 3),
                      child: Row(
                        children: [
                          Container(
                            width: 22,
                            height: 26,
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFD5E2),
                              borderRadius: BorderRadius.circular(3),
                              border: Border.all(
                                color: const Color(0xFFCBD5E1),
                                width: 0.5,
                              ),
                            ),
                            child: const Icon(
                              Icons.face_rounded,
                              size: 17,
                              color: Color(0xFF9D174D),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    'Snabbit Expert',
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 6,
                                      fontWeight: FontWeight.w700,
                                      color: const Color(0xFF1E293B),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Container(
                                  height: 2,
                                  width: 34,
                                  color: const Color(0xFF94A3B8),
                                ),
                                const SizedBox(height: 2),
                                Container(
                                  height: 2,
                                  width: 24,
                                  color: const Color(0xFFCBD5E1),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            bottom: 0,
            left: 2,
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.92),
                border: Border.all(color: const Color(0xFF64748B), width: 1.5),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x15000000),
                    blurRadius: 4,
                    offset: Offset(0, 1),
                  ),
                ],
              ),
              child: Container(
                margin: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFF94A3B8),
                    width: 0.8,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'POLICE',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 5,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF475569),
                        letterSpacing: 0.3,
                      ),
                    ),
                    const Icon(
                      Icons.check_rounded,
                      size: 10,
                      color: Color(0xFF16A34A),
                    ),
                    Text(
                      'VERIFIED',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 4.5,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF475569),
                        letterSpacing: 0.2,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TrainedExpertsGraphic extends StatelessWidget {
  const _TrainedExpertsGraphic();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.asset(
        'assets/images/home_experts.jpeg',
        fit: BoxFit.cover,
        width: 90,
        height: 82,
        errorBuilder: (_, __, ___) => const Center(
          child: Icon(
            Icons.school_rounded,
            size: 38,
            color: AppColors.appPrimaryColor,
          ),
        ),
      ),
    );
  }
}

class _CertificateGraphic extends StatelessWidget {
  const _CertificateGraphic();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 90,
      height: 82,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 82,
            height: 72,
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFDF9),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: const Color(0xFFE2D6C0), width: 1.2),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x10000000),
                  blurRadius: 5,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 3),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFEFE6D4), width: 0.8),
                borderRadius: BorderRadius.circular(3),
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.center,
                child: SizedBox(
                  width: 62,
                  height: 52,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.star_rounded,
                            size: 6.5,
                            color: Color(0xFFD97706),
                          ),
                          const SizedBox(width: 1.5),
                          Text(
                            'CERTIFICATE',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 5,
                              fontWeight: FontWeight.w800,
                              color: const Color(0xFF78350F),
                              letterSpacing: 0.2,
                            ),
                          ),
                          const SizedBox(width: 1.5),
                          const Icon(
                            Icons.star_rounded,
                            size: 6.5,
                            color: Color(0xFFD97706),
                          ),
                        ],
                      ),
                      Container(
                        height: 2,
                        width: 48,
                        color: const Color(0xFFCBD5E1),
                      ),
                      Container(
                        height: 2,
                        width: 38,
                        color: const Color(0xFFE2E8F0),
                      ),
                      Container(
                        height: 2,
                        width: 42,
                        color: const Color(0xFFE2E8F0),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            height: 1.5,
                            width: 16,
                            color: const Color(0xFF94A3B8),
                          ),
                          Container(
                            height: 1.5,
                            width: 16,
                            color: const Color(0xFF94A3B8),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          Positioned(
            right: 4,
            bottom: 2,
            child: SizedBox(
              width: 32,
              height: 36,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned(
                    bottom: 0,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Transform.rotate(
                          angle: -0.25,
                          child: Container(
                            width: 6,
                            height: 14,
                            color: AppColors.appPrimaryColor,
                          ),
                        ),
                        const SizedBox(width: 2),
                        Transform.rotate(
                          angle: 0.25,
                          child: Container(
                            width: 6,
                            height: 14,
                            color: AppColors.appPrimaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    top: 2,
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.appPrimaryColor,
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x25000000),
                            blurRadius: 3,
                            offset: Offset(0, 1),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Container(
                          width: 17,
                          height: 17,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFFFFD700),
                          ),
                          child: const Icon(
                            Icons.check_rounded,
                            size: 12,
                            color: Color(0xFF78350F),
                          ),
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

class _NamastePartnerGraphic extends StatelessWidget {
  const _NamastePartnerGraphic();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 90,
      height: 82,
      child: Center(
        child: Container(
          width: 74,
          height: 74,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Color(0xFFFFF0F5),
          ),
          child: ClipOval(
            child: Image.asset(
              'assets/images/lady_my_bookings.png',
              width: 74,
              height: 74,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Image.asset(
                'assets/images/Lady_my_bookings.png',
                width: 74,
                height: 74,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    const CustomPaint(painter: _NamastePartnerPainter()),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NamastePartnerPainter extends CustomPainter {
  const _NamastePartnerPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;

    final skinPaint = Paint()..color = const Color(0xFFD4A373);
    canvas.drawCircle(Offset(cx, cy - 14), 11, skinPaint);

    final hairPaint = Paint()..color = const Color(0xFF262626);
    final hairPath = Path()
      ..addArc(
        Rect.fromCircle(center: Offset(cx, cy - 16), radius: 12),
        3.14,
        3.14,
      )
      ..lineTo(cx + 12, cy - 14)
      ..arcToPoint(
        Offset(cx - 12, cy - 14),
        radius: const Radius.circular(12),
        clockwise: false,
      )
      ..close();
    canvas.drawPath(hairPath, hairPaint);

    final bindiPaint = Paint()..color = const Color(0xFFDC2626);
    canvas.drawCircle(Offset(cx, cy - 16), 1.2, bindiPaint);

    final pinkPaint = Paint()..color = const Color(0xFFDE3163);
    final bodyPath = Path()
      ..moveTo(cx - 14, cy + 28)
      ..lineTo(cx - 16, cy + 5)
      ..quadraticBezierTo(cx - 9, cy - 2, cx, cy - 1)
      ..quadraticBezierTo(cx + 9, cy - 2, cx + 16, cy + 5)
      ..lineTo(cx + 14, cy + 28)
      ..close();
    canvas.drawPath(bodyPath, pinkPaint);

    final collarPaint = Paint()
      ..color = const Color(0xFFBE185D)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    canvas.drawLine(Offset(cx - 6, cy - 1), Offset(cx, cy + 6), collarPaint);
    canvas.drawLine(Offset(cx + 6, cy - 1), Offset(cx, cy + 6), collarPaint);

    final handPaint = Paint()..color = const Color(0xFFD4A373);
    final handPath = Path()
      ..moveTo(cx, cy + 3)
      ..lineTo(cx - 4, cy + 11)
      ..quadraticBezierTo(cx, cy + 14, cx + 4, cy + 11)
      ..close();
    canvas.drawPath(handPath, handPaint);

    final detailPaint = Paint()
      ..color = const Color(0xFFB88258)
      ..strokeWidth = 0.8
      ..style = PaintingStyle.stroke;
    canvas.drawLine(Offset(cx, cy + 4), Offset(cx, cy + 12), detailPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    const faded = Color(0xFFCBD5E1);
    return Padding(
      padding: const EdgeInsets.only(top: 48, bottom: 24),
      child: Center(
        child: Column(
          children: [
            Text(
              'Snabbit',
              style: AppTextStyle.brandLogo(size: 34).copyWith(color: faded),
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'made_in_india'.tr,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.0,
                    color: faded,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.favorite_rounded, size: 14, color: faded),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

void showSavedAddressSheet(
  HomeController controller, {
  bool fromYourExperts = false,
}) {
  Get.bottomSheet(
    _SavedAddressSheet(
      controller: controller,
      fromYourExperts: fromYourExperts,
    ),
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
  );
}

void showBookHouseHelpSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (ctx) => Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.fromLTRB(
        20,
        14,
        20,
        24 + MediaQuery.of(ctx).padding.bottom,
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFE2E8F0),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'book_house_help'.tr,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1E1E1E),
              ),
            ),
            const SizedBox(height: 18),
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    flex: 10,
                    child: _ScheduleCard(
                      onTap: () {
                        Navigator.pop(ctx);
                        showScheduleSheet(context);
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 19,
                    child: _InstantCard(
                      onTap: () {
                        Navigator.pop(ctx);
                        showInstantSheet(context);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

void showDeleteAddressConfirmationSheet({
  required BuildContext context,
  required VoidCallback onConfirmDelete,
}) {
  Get.bottomSheet(
    Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFE2E8F0),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'are_you_sure_delete_address'.tr,
              textAlign: TextAlign.center,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 16.5,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Get.back();
                      onConfirmDelete();
                    },
                    child: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppColors.appPrimaryColor,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'yes_delete'.tr,
                        style: GoogleFonts.plusJakartaSans(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: () => Get.back(),
                    child: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'no'.tr,
                        style: GoogleFonts.plusJakartaSans(
                          color: const Color(0xFF1E293B),
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
  );
}

class _SavedAddressSheet extends StatelessWidget {
  final HomeController controller;
  final bool fromYourExperts;

  const _SavedAddressSheet({
    required this.controller,
    this.fromYourExperts = false,
  });

  void _onAddAddress() {
    Get.back();
    Get.toNamed(
      Routes.LOCATION,
      arguments: {
        'fromHome': true,
        'addAddress': true,
        'fromYourExperts': fromYourExperts,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final maxH = MediaQuery.of(context).size.height * 0.85;
    return Container(
      constraints: BoxConstraints(maxHeight: maxH),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: SafeArea(
        top: false,
        child: Obx(() {
          final items = controller.savedAddresses.toList();
          final selected = controller.selectedAddressId.value;

          return Column(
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
                      onTap: _onAddAddress,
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
              if (items.isEmpty) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 32, 24, 28),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const _EmptySavedAddressIllustration(),
                      const SizedBox(height: 24),
                      Text(
                        'no_saved_addresses'.tr,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF1E293B),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'add_address_desc'.tr,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 14.5,
                          color: const Color(0xFF64748B),
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 36),
                      AppButton(
                        text: 'add_address'.tr,
                        onPressed: _onAddAddress,
                      ),
                    ],
                  ),
                ),
              ] else ...[
                Flexible(
                  child: ListView.builder(
                    shrinkWrap: true,
                    padding: const EdgeInsets.fromLTRB(22, 12, 18, 24),
                    itemCount: items.length,
                    itemBuilder: (ctx, i) => _AddressTile(
                      controller: controller,
                      item: items[i],
                      selected: items[i]['id'].toString() == selected,
                      fromYourExperts: fromYourExperts,
                      onTap: () =>
                          controller.selectAddress(items[i]['id'].toString()),
                    ),
                  ),
                ),
              ],
            ],
          );
        }),
      ),
    );
  }
}

class _AddressTile extends StatelessWidget {
  final HomeController controller;
  final Map<String, dynamic> item;
  final bool selected;
  final bool fromYourExperts;
  final VoidCallback onTap;

  const _AddressTile({
    required this.controller,
    required this.item,
    required this.selected,
    this.fromYourExperts = false,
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
            PopupMenuButton<String>(
              tooltip: '',
              padding: EdgeInsets.zero,
              elevation: 6,
              shadowColor: Colors.black.withValues(alpha: 0.18),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              color: Colors.white,
              surfaceTintColor: Colors.white,
              offset: const Offset(-10, 42),
              onSelected: (value) {
                if (value == 'edit') {
                  if (fromYourExperts) {
                    Get.back();
                    Get.toNamed(
                      Routes.LOCATION_MAP,
                      arguments: {
                        'fromHome': true,
                        'isEditing': true,
                        'editAddressId': item['id'],
                        'editItem': item,
                        'address': item['address'],
                        'lat': item['lat'],
                        'lng': item['lng'],
                        'fromYourExperts': true,
                      },
                    );
                  } else {
                    controller.editAddress(item);
                  }
                } else if (value == 'delete') {
                  showDeleteAddressConfirmationSheet(
                    context: context,
                    onConfirmDelete: () =>
                        controller.deleteAddress(item['id'].toString()),
                  );
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem<String>(
                  value: 'edit',
                  height: 44,
                  child: Row(
                    children: [
                      const Icon(
                        Icons.edit_outlined,
                        size: 20,
                        color: Color(0xFF1E293B),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'edit'.tr,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF1E293B),
                        ),
                      ),
                    ],
                  ),
                ),
                const PopupMenuDivider(height: 1),
                PopupMenuItem<String>(
                  value: 'delete',
                  height: 44,
                  child: Row(
                    children: [
                      const Icon(
                        Icons.delete_outline_rounded,
                        size: 20,
                        color: Color(0xFFEF4444),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'delete'.tr,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFFEF4444),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              child: Container(
                width: 36,
                height: 36,
                margin: const EdgeInsets.only(top: 12),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFFE6E6E6),
                    width: 1.5,
                  ),
                ),
                child: const Icon(
                  Icons.more_horiz_rounded,
                  size: 20,
                  color: AppColors.appTextDark,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptySavedAddressIllustration extends StatelessWidget {
  const _EmptySavedAddressIllustration();

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/icons/Saved_address.png',
      width: 130,
      height: 130,
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) => Image.asset(
        'assets/icons/saved_address.png',
        width: 130,
        height: 130,
        fit: BoxFit.contain,
      ),
    );
  }
}
