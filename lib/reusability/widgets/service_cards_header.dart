import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class _ServiceItem {
  final String title;
  final String image;
  final IconData icon;
  final List<Color> colors;

  const _ServiceItem(this.title, this.image, this.icon, this.colors);
}

/// Top banner of the login screen matching Image & Video:
/// 3-column staggered collage of rounded service cards with titles,
/// centre column fully visible and side columns peeking in.
/// Features a smooth upward staggered entrance animation on load.
class ServiceCardsHeader extends StatefulWidget {
  final AnimationController? animController;

  const ServiceCardsHeader({
    super.key,
    this.animController,
  });

  @override
  State<ServiceCardsHeader> createState() => _ServiceCardsHeaderState();
}

class _ServiceCardsHeaderState extends State<ServiceCardsHeader>
    with SingleTickerProviderStateMixin {
  AnimationController? _internalController;
  AnimationController get _effectiveController =>
      widget.animController ?? _internalController!;

  late Animation<double> _centerSlide;
  late Animation<double> _leftSlide;
  late Animation<double> _rightSlide;

  static const _left = [
    _ServiceItem(
      'Kitchen\nCleaning',
      'assets/images/kitchen.png',
      Icons.kitchen_rounded,
      [Color(0xFFD9B48F), Color(0xFF8C5A34)],
    ),
    _ServiceItem(
      'Home\nCare',
      'assets/images/home_care.png',
      Icons.chair_rounded,
      [Color(0xFFB9C3CC), Color(0xFF5F6B76)],
    ),
  ];

  static const _center = [
    _ServiceItem(
      'Dusting',
      'assets/images/dusting.png',
      Icons.cleaning_services_rounded,
      [Color(0xFFF1EDE6), Color(0xFFB9AE9C)],
    ),
    _ServiceItem(
      'Everyday\nCleaning',
      'assets/images/everyday_cleaning.png',
      Icons.cleaning_services_outlined,
      [Color(0xFFE9ECEE), Color(0xFFA5ADB3)],
    ),
  ];

  static const _right = [
    _ServiceItem(
      'Gardening',
      'assets/images/gardening.png',
      Icons.yard_rounded,
      [Color(0xFFC8C8C8), Color(0xFF7F7F7F)],
    ),
    _ServiceItem(
      'Laundry',
      'assets/images/laundry.png',
      Icons.local_laundry_service_rounded,
      [Color(0xFFE8A867), Color(0xFFA9622B)],
    ),
  ];

  @override
  void initState() {
    super.initState();
    if (widget.animController == null) {
      _internalController = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1000),
      );
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _internalController?.forward(from: 0.0);
      });
    }
    _setupAnimations();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Pre-cache all header card images for immediate zero-latency rendering
    for (final item in [..._left, ..._center, ..._right]) {
      precacheImage(AssetImage(item.image), context);
    }
  }

  @override
  void didUpdateWidget(covariant ServiceCardsHeader oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.animController != widget.animController) {
      _setupAnimations();
    }
  }

  void _setupAnimations() {
    final controller = _effectiveController;
    // Visibly starts lower down (+140px, +100px, +120px) and smoothly slides up into resting position
    _centerSlide = Tween<double>(begin: 140.0, end: 0.0).animate(
      CurvedAnimation(
        parent: controller,
        curve: const Interval(0.0, 0.90, curve: Curves.easeOutCubic),
      ),
    );

    _leftSlide = Tween<double>(begin: 100.0, end: 0.0).animate(
      CurvedAnimation(
        parent: controller,
        curve: const Interval(0.04, 0.95, curve: Curves.easeOutCubic),
      ),
    );

    _rightSlide = Tween<double>(begin: 120.0, end: 0.0).animate(
      CurvedAnimation(
        parent: controller,
        curve: const Interval(0.08, 1.0, curve: Curves.easeOutCubic),
      ),
    );
  }

  @override
  void reassemble() {
    super.reassemble();
    _internalController?.forward(from: 0.0);
  }

  @override
  void dispose() {
    _internalController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final cardW = w * 0.565;
    final cardH = cardW * 0.94;
    final gap = w * 0.048;
    final centerLeft = (w - cardW) / 2;
    final leftColX = w * 0.12 - cardW;
    final rightColX = w * 0.86;

    // Top card starts slightly above top so "Dusting" is visible and card 2 is fully visible
    final centerTop = -cardH * 0.16;
    final totalH = (cardH * 2) + gap + centerTop;

    // Side columns are shifted down so their 2nd card aligns nicely
    final sideSecondTop = w * 0.283;
    final sideFirstTop = sideSecondTop - cardH - gap;

    return SizedBox(
      width: w,
      height: totalH,
      child: AnimatedBuilder(
        animation: _effectiveController,
        builder: (context, _) {
          return Stack(
            clipBehavior: Clip.none,
            children: [
              _column(_left, leftColX, sideFirstTop + _leftSlide.value, cardW, cardH, gap),
              _column(_center, centerLeft, centerTop + _centerSlide.value, cardW, cardH, gap),
              _column(_right, rightColX, sideFirstTop + _rightSlide.value, cardW, cardH, gap),
            ],
          );
        },
      ),
    );
  }

  Widget _column(
    List<_ServiceItem> items,
    double x,
    double top,
    double cardW,
    double cardH,
    double gap,
  ) {
    return Positioned(
      left: x,
      top: top,
      width: cardW,
      child: Column(
        children: [
          for (int i = 0; i < items.length; i++) ...[
            _ServiceCard(item: items[i], width: cardW, height: cardH),
            if (i != items.length - 1) SizedBox(height: gap),
          ],
        ],
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final _ServiceItem item;
  final double width;
  final double height;

  const _ServiceCard({
    required this.item,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(width * 0.075),
      child: SizedBox(
        width: width,
        height: height,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Soft neutral background so there is zero icon/gradient flicker
            const DecoratedBox(
              decoration: BoxDecoration(
                color: Color(0xFFF0F0F2),
              ),
            ),
            // Real photo (pre-cached, loads directly with zero blink)
            Image.asset(
              item.image,
              fit: BoxFit.cover,
              gaplessPlayback: true,
              errorBuilder: (_, __, ___) => DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: item.colors,
                  ),
                ),
              ),
            ),
            // Bottom shade so the white label stays readable
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.center,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x00000000), Color(0x59000000)],
                ),
              ),
            ),
            Positioned(
              left: 12,
              right: 12,
              bottom: height * 0.12,
              child: Text(
                item.title,
                textAlign: TextAlign.center,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: width * 0.1,
                  height: 1.1,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  shadows: const [
                    Shadow(color: Color(0x40000000), blurRadius: 8),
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
