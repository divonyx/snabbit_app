import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class HelperAvatar extends StatelessWidget {
  final double size;
  final bool showClockBadge;

  const HelperAvatar({super.key, this.size = 52, this.showClockBadge = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset(
          'assets/images/lady_my_bookings.png',
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Image.asset(
            'assets/images/Lady_my_bookings.png',
            width: size,
            height: size,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => const Center(
              child: Icon(Icons.person, color: Color(0xFF64748B)),
            ),
          ),
        ),
      ),
    );
  }
}

// class _NamasteHelperPainter extends CustomPainter {
//   const _NamasteHelperPainter();

//   @override
//   void paint(Canvas canvas, Size size) {
//     final cx = size.width / 2;
//     final cy = size.height / 2;
//     final scale = size.width / 74.0;

//     canvas.save();
//     canvas.translate(cx, cy);
//     canvas.scale(scale);

//     // Head
//     final skinPaint = Paint()..color = const Color(0xFFD4A373);
//     canvas.drawCircle(const Offset(0, -14), 11, skinPaint);

//     // Hair
//     final hairPaint = Paint()..color = const Color(0xFF262626);
//     final hairPath = Path()
//       ..addArc(
//         Rect.fromCircle(center: const Offset(0, -16), radius: 12),
//         math.pi,
//         math.pi,
//       )
//       ..lineTo(12, -14)
//       ..arcToPoint(
//         const Offset(-12, -14),
//         radius: const Radius.circular(12),
//         clockwise: false,
//       )
//       ..close();
//     canvas.drawPath(hairPath, hairPaint);

//     // Bindi
//     final bindiPaint = Paint()..color = const Color(0xFFDC2626);
//     canvas.drawCircle(const Offset(0, -16), 1.3, bindiPaint);

//     // Uniform / Body
//     final pinkPaint = Paint()..color = const Color(0xFFDE3163);
//     final bodyPath = Path()
//       ..moveTo(-14, 28)
//       ..lineTo(-16, 5)
//       ..quadraticBezierTo(-9, -2, 0, -1)
//       ..quadraticBezierTo(9, -2, 16, 5)
//       ..lineTo(14, 28)
//       ..close();
//     canvas.drawPath(bodyPath, pinkPaint);

//     // Collar
//     final collarPaint = Paint()
//       ..color = const Color(0xFFBE185D)
//       ..strokeWidth = 2
//       ..style = PaintingStyle.stroke;
//     canvas.drawLine(const Offset(-6, -1), const Offset(0, 6), collarPaint);
//     canvas.drawLine(const Offset(6, -1), const Offset(0, 6), collarPaint);

//     // Hands (Namaste)
//     final handPaint = Paint()..color = const Color(0xFFD4A373);
//     final handPath = Path()
//       ..moveTo(0, 3)
//       ..lineTo(-4, 11)
//       ..quadraticBezierTo(0, 14, 4, 11)
//       ..close();
//     canvas.drawPath(handPath, handPaint);

//     final detailPaint = Paint()
//       ..color = const Color(0xFFB88258)
//       ..strokeWidth = 0.8
//       ..style = PaintingStyle.stroke;
//     canvas.drawLine(const Offset(0, 4), const Offset(0, 12), detailPaint);

//     canvas.restore();
//   }

//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
// }
