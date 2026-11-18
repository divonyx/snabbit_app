import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../reusability/shared/app_snackbar.dart';
import '../../../../reusability/theme/app_colors.dart';
import '../../../../reusability/utils/utils.dart';
import '../../../../reusability/widgets/snabbit_logo.dart';

void showOneTimeOfferSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black.withOpacity(0.55),
    clipBehavior: Clip.none,
    builder: (_) => const OneTimeOfferSheet(),
  );
}

class OneTimeOfferSheet extends StatelessWidget {
  const OneTimeOfferSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Pink bottom sheet card
        Container(
          margin: const EdgeInsets.only(top: 55),
          decoration: const BoxDecoration(
            color: Color(0xFFFFEEF5),
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                16,
                20,
                MediaQuery.of(context).padding.bottom + 16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Top close button row
                  Align(
                    alignment: Alignment.topRight,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.close_rounded,
                          size: 18,
                          color: Color(0xFF555555),
                        ),
                      ),
                    ),
                  ),

                  // Spacing to clear the overlapping ticket
                  const SizedBox(height: 38),

                  // ✦ ONE TIME OFFER ✦
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.auto_awesome, size: 14, color: AppColors.appPrimaryColor),
                      const SizedBox(width: 6),
                      Text(
                        'ONE TIME OFFER',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: AppColors.appPrimaryColor,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Icon(Icons.auto_awesome, size: 14, color: AppColors.appPrimaryColor),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // 2 VISITS FOR ₹598 ₹99
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '2 VISITS FOR ',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 23,
                            fontWeight: FontWeight.w800,
                            color: const Color(0xFF1E1E1E),
                            letterSpacing: -0.5,
                          ),
                        ),
                        TextSpan(
                          text: '₹598',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 23,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF8E8E93),
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                        const TextSpan(text: ' '),
                        TextSpan(
                          text: '₹99',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 23,
                            fontWeight: FontWeight.w800,
                            color: AppColors.appPrimaryColor,
                            decoration: TextDecoration.none,
                          ),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),

                  // White detail pill card
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        // Left: 2 x 60 mins visits
                        Expanded(
                          child: Row(
                            children: [
                              Container(
                                width: 28,
                                height: 28,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF222222),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.access_time_filled_rounded,
                                  size: 16,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '2 x 60 mins visits',
                                      style: GoogleFonts.plusJakartaSans(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                        color: const Color(0xFF1E1E1E),
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      'at ₹50 each',
                                      style: GoogleFonts.plusJakartaSans(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: const Color(0xFF6B7280),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Divider
                        Container(
                          height: 30,
                          width: 1,
                          color: const Color(0xFFE5E7EB),
                          margin: const EdgeInsets.symmetric(horizontal: 12),
                        ),

                        // Right: Valid for 10 days
                        Row(
                          children: [
                            const Icon(
                              Icons.calendar_month_rounded,
                              size: 20,
                              color: Color(0xFF222222),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Valid for 10 days',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF1E1E1E),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Buy for ₹99 button
                  GestureDetector(
                    onTap: () {
                      Utils().setBox('starter_pack_purchased', true);
                      Navigator.pop(context);
                      AppSnackbar.success(
                        'Starter Pack activated! Enjoy 2 visits at ₹50 each.',
                      );
                    },
                    child: Container(
                      height: 52,
                      width: double.infinity,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.appPrimaryColor,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.appPrimaryColor.withOpacity(0.35),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: 'Buy for ₹99 ',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            TextSpan(
                              text: '₹598',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.white70,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        // Starter Pack Tickets Graphic (centered horizontally, protrudes above sheet top)
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Center(
            child: const _StarterPackTicketsGraphic(),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// 2 Overlapping Starter Pack Tickets Graphic (matches user image 1)
// ---------------------------------------------------------------------------
class _StarterPackTicketsGraphic extends StatelessWidget {
  const _StarterPackTicketsGraphic();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 125,
      width: 260,
      child: Center(
        child: Transform.scale(
          scale: 1.6,
          alignment: Alignment.center,
          child: Image.asset(
            'assets/images/starter_pack_offer.png',
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}

class _SingleTicket extends StatelessWidget {
  final Color color;
  final double opacity;

  const _SingleTicket({
    required this.color,
    this.opacity = 1.0,
  });

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: const _TicketClipper(notchRadius: 5.5, notchCount: 4),
      child: Container(
        width: 250,
        height: 114,
        decoration: BoxDecoration(
          color: color.withOpacity(opacity),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Stack(
          children: [
            // Pink sparkle star watermark in centre
            Positioned(
              left: 90,
              top: 10,
              child: Opacity(
                opacity: 0.35,
                child: CustomPaint(
                  size: const Size(80, 80),
                  painter: const SparkleStarPainter(color: Color(0xFFFF529A)),
                ),
              ),
            ),

            Row(
              children: [
                // Left stub with "Snabbit" rotated
                Container(
                  width: 50,
                  alignment: Alignment.center,
                  child: RotatedBox(
                    quarterTurns: 3,
                    child: Text(
                      'Snabbit',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ),
                ),

                // Dashed vertical separator line
                CustomPaint(
                  size: const Size(1, 114),
                  painter: _DashedLinePainter(),
                ),

                // Right main ticket section
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(14, 10, 16, 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Top row: ₹299 ₹50, 60 mins visit
                        Align(
                          alignment: Alignment.topRight,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    '₹299',
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 13,
                                      color: Colors.white70,
                                      decoration: TextDecoration.lineThrough,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '₹50',
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 19,
                                      fontWeight: FontWeight.w800,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                '60 mins visit',
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 10,
                                  color: Colors.white.withOpacity(0.9),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Bottom: STARTER PACK
                        Text(
                          'STARTER PACK',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                            fontStyle: FontStyle.italic,
                            color: Colors.white,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Dashed Line Painter
// ---------------------------------------------------------------------------
class _DashedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.3)
      ..strokeWidth = 1.2;

    const dashHeight = 4.0;
    const dashSpace = 3.0;
    double startY = 6;
    while (startY < size.height - 6) {
      canvas.drawLine(Offset(0, startY), Offset(0, startY + dashHeight), paint);
      startY += dashHeight + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ---------------------------------------------------------------------------
// Ticket Clipper with right-side semi-circle notches
// ---------------------------------------------------------------------------
class _TicketClipper extends CustomClipper<Path> {
  final double notchRadius;
  final int notchCount;

  const _TicketClipper({this.notchRadius = 5.5, this.notchCount = 4});

  @override
  Path getClip(Size size) {
    final path = Path();
    const r = 14.0;

    path.moveTo(r, 0);
    path.lineTo(size.width - r, 0);
    path.quadraticBezierTo(size.width, 0, size.width, r);

    // Right edge with 4 circular notches
    final spacing = (size.height - (notchRadius * 2 * notchCount)) / (notchCount + 1);
    double currentY = 0;
    for (int i = 0; i < notchCount; i++) {
      currentY += spacing;
      path.lineTo(size.width, currentY);
      path.arcToPoint(
        Offset(size.width, currentY + notchRadius * 2),
        radius: Radius.circular(notchRadius),
        clockwise: false,
      );
      currentY += notchRadius * 2;
    }

    path.lineTo(size.width, size.height - r);
    path.quadraticBezierTo(size.width, size.height, size.width - r, size.height);
    path.lineTo(r, size.height);
    path.quadraticBezierTo(0, size.height, 0, size.height - r);
    path.lineTo(0, r);
    path.quadraticBezierTo(0, 0, r, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
