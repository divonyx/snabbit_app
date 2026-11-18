import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';

/// 4-pointed sparkle star painter matching the Snabbit brand mark
class SparkleStarPainter extends CustomPainter {
  final Color color;

  const SparkleStarPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    final w = size.width;
    final h = size.height;
    final path = Path()
      ..moveTo(w / 2, 0)
      ..quadraticBezierTo(w / 2, h / 2, w, h / 2)
      ..quadraticBezierTo(w / 2, h / 2, w / 2, h)
      ..quadraticBezierTo(w / 2, h / 2, 0, h / 2)
      ..quadraticBezierTo(w / 2, h / 2, w / 2, 0)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant SparkleStarPainter oldDelegate) =>
      oldDelegate.color != color;
}

/// "Snabbit✦" brand logo with 4-point sparkle star
class SnabbitLogo extends StatelessWidget {
  final Color color;
  final double fontSize;

  const SnabbitLogo({
    super.key,
    this.color = AppColors.appPrimaryColor,
    this.fontSize = 42,
  });

  @override
  Widget build(BuildContext context) {
    final starSize = fontSize * 0.32;
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Snabbit',
          style: GoogleFonts.plusJakartaSans(
            fontSize: fontSize,
            fontWeight: FontWeight.w800,
            color: color,
            letterSpacing: -1.2,
            height: 1.0,
          ),
        ),
        Padding(
          padding: EdgeInsets.only(
            left: fontSize * 0.06,
            top: fontSize * 0.04,
          ),
          child: CustomPaint(
            size: Size(starSize, starSize),
            painter: SparkleStarPainter(color: color),
          ),
        ),
      ],
    );
  }
}
