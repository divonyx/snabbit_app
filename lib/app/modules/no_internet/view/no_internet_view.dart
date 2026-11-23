import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../reusability/theme/app_colors.dart';
import '../controller/no_internet_controller.dart';

class NoInternetView extends GetView<NoInternetController> {
  const NoInternetView({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: IntrinsicHeight(
                    child: Column(
                      children: [
                        // Top Title: "Snabbit"
                        Padding(
                          padding: const EdgeInsets.only(top: 24.0, bottom: 12.0),
                          child: Center(
                            child: Text(
                              'Snabbit',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 26,
                                fontWeight: FontWeight.w800,
                                color: AppColors.appPrimaryColor,
                                letterSpacing: -0.5,
                              ),
                            ),
                          ),
                        ),

                        const Spacer(flex: 2),

                        // Center Hand Holding Phone Illustration
                        Center(
                          child: SizedBox(
                            width: 220,
                            height: 230,
                            child: CustomPaint(
                              painter: _HandHoldingPhonePainter(),
                            ),
                          ),
                        ),

                        const SizedBox(height: 32),

                        // Heading: "Oops! Something went wrong"
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24.0),
                          child: Text(
                            'Oops! Something went wrong',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 21,
                              fontWeight: FontWeight.w800,
                              color: const Color(0xFF1E293B),
                              letterSpacing: -0.3,
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        // Subtitle
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 36.0),
                          child: Text(
                            'Our team is working to fix it.\nPlease try again or check back soon',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xFF64748B),
                              height: 1.45,
                            ),
                          ),
                        ),

                        const SizedBox(height: 32),

                        // "Try again" Button
                        Obx(() {
                          final loading = controller.isLoading.value;
                          return SizedBox(
                            width: 130,
                            height: 46,
                            child: OutlinedButton(
                              onPressed: loading ? null : () => controller.tryAgain(),
                              style: OutlinedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: const Color(0xFF1E293B),
                                side: const BorderSide(
                                  color: Color(0xFF334155),
                                  width: 1.5,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                padding: EdgeInsets.zero,
                                elevation: 0,
                              ),
                              child: loading
                                  ? const SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2.2,
                                        color: Color(0xFF1E293B),
                                      ),
                                    )
                                  : Text(
                                      'Try again',
                                      style: GoogleFonts.plusJakartaSans(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                        color: const Color(0xFF1E293B),
                                      ),
                                    ),
                            ),
                          );
                        }),

                        const Spacer(flex: 3),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Custom painter rendering the hand holding phone with disconnected Wi-Fi
class _HandHoldingPhonePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Base colors matching screenshot
    final handColor = const Color(0xFFEEF2F6);
    final handBorderColor = const Color(0xFFE2E8F0);
    final phoneBorderColor = const Color(0xFFCBD5E1);
    final wifiPinkColor = const Color(0xFFFFA5C8);

    // -------------------------------------------------------------
    // 1. Hand Back Layer (Palm & Wrist)
    // -------------------------------------------------------------
    final handPath = Path();
    // Start at bottom wrist
    handPath.moveTo(w * 0.30, h * 1.0);
    // Wrist left curve up towards thumb base
    handPath.quadraticBezierTo(
      w * 0.28, h * 0.78,
      w * 0.32, h * 0.60,
    );
    // Thumb reaching to left phone bezel
    handPath.cubicTo(
      w * 0.33, h * 0.50,
      w * 0.36, h * 0.42,
      w * 0.42, h * 0.44,
    );
    // Thumb edge touching phone
    handPath.lineTo(w * 0.42, h * 0.62);
    // Across palm behind phone
    handPath.lineTo(w * 0.68, h * 0.62);
    // Right side fingers curl from behind phone
    handPath.lineTo(w * 0.68, h * 0.85);
    // Right wrist curve down
    handPath.quadraticBezierTo(
      w * 0.58, h * 0.95,
      w * 0.52, h * 1.0,
    );
    handPath.close();

    final handPaint = Paint()
      ..color = handColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(handPath, handPaint);

    // -------------------------------------------------------------
    // 2. Right Fingers (4 fingers peeking around right edge of phone)
    // -------------------------------------------------------------
    final phoneLeft = w * 0.38;
    final phoneRight = w * 0.66;
    final phoneTop = h * 0.16;
    final phoneBottom = h * 0.84;
    final phoneWidth = phoneRight - phoneLeft;
    final phoneHeight = phoneBottom - phoneTop;

    final fingerPaints = Paint()
      ..color = handColor
      ..style = PaintingStyle.fill;

    final fingerStroke = Paint()
      ..color = handBorderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    final fingerHeights = [
      phoneTop + phoneHeight * 0.30,
      phoneTop + phoneHeight * 0.42,
      phoneTop + phoneHeight * 0.54,
      phoneTop + phoneHeight * 0.66,
    ];

    for (final fy in fingerHeights) {
      final fRect = RRect.fromRectAndRadius(
        Rect.fromLTWH(phoneRight - 6, fy, 20, 16),
        const Radius.circular(8),
      );
      canvas.drawRRect(fRect, fingerPaints);
      canvas.drawRRect(fRect, fingerStroke);
    }

    // -------------------------------------------------------------
    // 3. Phone Body
    // -------------------------------------------------------------
    final phoneRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(phoneLeft, phoneTop, phoneWidth, phoneHeight),
      const Radius.circular(20),
    );

    // Phone background fill (white)
    canvas.drawRRect(
      phoneRect,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.fill,
    );

    // Phone outline border
    canvas.drawRRect(
      phoneRect,
      Paint()
        ..color = phoneBorderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.8,
    );

    // Speaker notch at the top
    final speakerWidth = phoneWidth * 0.28;
    final speakerHeight = 3.2;
    final speakerRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(phoneLeft + phoneWidth / 2, phoneTop + 10),
        width: speakerWidth,
        height: speakerHeight,
      ),
      const Radius.circular(2),
    );
    canvas.drawRRect(
      speakerRect,
      Paint()
        ..color = phoneBorderColor
        ..style = PaintingStyle.fill,
    );

    // -------------------------------------------------------------
    // 4. Wi-Fi Disconnected Graphic on Screen
    // -------------------------------------------------------------
    final wifiCenter = Offset(
      phoneLeft + phoneWidth / 2 - 2,
      phoneTop + phoneHeight * 0.44,
    );

    final wifiPaint = Paint()
      ..color = wifiPinkColor
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // Outer arc
    wifiPaint.strokeWidth = 3.2;
    canvas.drawArc(
      Rect.fromCircle(center: wifiCenter, radius: 24),
      -math.pi * 0.72,
      math.pi * 0.44,
      false,
      wifiPaint,
    );

    // Middle arc
    wifiPaint.strokeWidth = 3.0;
    canvas.drawArc(
      Rect.fromCircle(center: wifiCenter, radius: 16),
      -math.pi * 0.72,
      math.pi * 0.44,
      false,
      wifiPaint,
    );

    // Inner arc
    wifiPaint.strokeWidth = 2.8;
    canvas.drawArc(
      Rect.fromCircle(center: wifiCenter, radius: 9),
      -math.pi * 0.72,
      math.pi * 0.44,
      false,
      wifiPaint,
    );

    // Disconnected Badge (Circle with 'X' at bottom-right of Wi-Fi)
    final badgeCenter = Offset(wifiCenter.dx + 13, wifiCenter.dy + 8);
    final badgeRadius = 7.0;

    // Badge circle
    canvas.drawCircle(
      badgeCenter,
      badgeRadius,
      Paint()
        ..color = wifiPinkColor
        ..style = PaintingStyle.fill,
    );

    // White 'X' mark inside badge
    final xPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final xOffset = 2.6;
    canvas.drawLine(
      Offset(badgeCenter.dx - xOffset, badgeCenter.dy - xOffset),
      Offset(badgeCenter.dx + xOffset, badgeCenter.dy + xOffset),
      xPaint,
    );
    canvas.drawLine(
      Offset(badgeCenter.dx + xOffset, badgeCenter.dy - xOffset),
      Offset(badgeCenter.dx - xOffset, badgeCenter.dy + xOffset),
      xPaint,
    );

    // -------------------------------------------------------------
    // 5. Thumb overlapping the left bezel of the phone
    // -------------------------------------------------------------
    final thumbRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        phoneLeft - 10,
        phoneTop + phoneHeight * 0.50,
        22,
        34,
      ),
      const Radius.circular(11),
    );
    canvas.drawRRect(thumbRect, fingerPaints);
    canvas.drawRRect(thumbRect, fingerStroke);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
