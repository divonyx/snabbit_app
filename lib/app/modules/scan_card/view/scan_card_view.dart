import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class ScanCardView extends StatefulWidget {
  const ScanCardView({super.key});

  @override
  State<ScanCardView> createState() => _ScanCardViewState();
}

class _ScanCardViewState extends State<ScanCardView>
    with SingleTickerProviderStateMixin {
  late AnimationController _rippleController;
  Timer? _timeoutTimer;
  Timer? _autoCloseTimer;

  bool _noCardDetected = false;

  @override
  void initState() {
    super.initState();

    _rippleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat();

    // After 5 seconds, transition to "No Card Detected!" as shown in the image
    _timeoutTimer = Timer(const Duration(seconds: 5), () {
      if (!mounted) return;
      setState(() {
        _noCardDetected = true;
      });
      _rippleController.stop();

      // After 2 seconds of showing "No Card Detected!", return to Add Card sheet
      _autoCloseTimer = Timer(const Duration(seconds: 2), () {
        if (mounted) Get.back();
      });
    });
  }

  @override
  void dispose() {
    _timeoutTimer?.cancel();
    _autoCloseTimer?.cancel();
    _rippleController.dispose();
    super.dispose();
  }

  void _onSimulateCardTap() {
    if (_noCardDetected) return;
    _timeoutTimer?.cancel();
    _autoCloseTimer?.cancel();
    // Successfully simulated card scan
    Get.back(
      result: {
        'cardNumber': '4532 8921 4455 1290',
        'expiry': '08/28',
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: const Color(0xFF121212),
          elevation: 0,
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Colors.white,
              size: 20,
            ),
            onPressed: () => Get.back(),
          ),
          centerTitle: false,
          titleSpacing: 0,
          title: Text(
            'Snabbit',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ),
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
                        const Spacer(flex: 1),

                        // Animated Scanning Circle
                        Center(
                          child: SizedBox(
                            width: 270,
                            height: 270,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                // Expanding ripples when scanning
                                if (!_noCardDetected)
                                  ...List.generate(3, (index) {
                                    return AnimatedBuilder(
                                      animation: _rippleController,
                                      builder: (context, child) {
                                        final delay = index * 0.33;
                                        final progress =
                                            (_rippleController.value + delay) %
                                                1.0;
                                        final size = 215 + (progress * 55);
                                        final opacity = (1.0 - progress)
                                            .clamp(0.0, 1.0);

                                        return Container(
                                          width: size,
                                          height: size,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              color: const Color(0xFF52525B)
                                                  .withOpacity(
                                                opacity * 0.45,
                                              ),
                                              width: 1.5,
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  }),

                                // Main central circle container with illustration
                                GestureDetector(
                                  onTap: _onSimulateCardTap,
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),
                                    width: 215,
                                    height: 215,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF18181B),
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: _noCardDetected
                                            ? const Color(0xFFEF4444)
                                            : const Color(0xFF3F3F46),
                                        width: _noCardDetected ? 2.5 : 1.5,
                                      ),
                                      boxShadow: _noCardDetected
                                          ? [
                                              BoxShadow(
                                                color: const Color(0xFFEF4444)
                                                    .withOpacity(0.35),
                                                blurRadius: 24,
                                                spreadRadius: 4,
                                              ),
                                            ]
                                          : null,
                                    ),
                                    child: Center(
                                      child: Image.asset(
                                        'assets/images/scan_card.png',
                                        width: 150,
                                        height: 150,
                                        fit: BoxFit.contain,
                                        errorBuilder: (_, __, ___) =>
                                            const Icon(
                                          Icons.credit_card_rounded,
                                          size: 70,
                                          color: Color(0xFF94A3B8),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Title (Tap Your Card! or No Card Detected!)
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 250),
                          child: Text(
                            _noCardDetected
                                ? 'no_card_detected'.tr
                                : 'tap_your_card'.tr,
                            key: ValueKey(_noCardDetected),
                            textAlign: TextAlign.center,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),

                        // Subtitle
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 32),
                          child: Text(
                            'place_device_against_card'.tr,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xFFA1A1AA),
                              height: 1.35,
                            ),
                          ),
                        ),

                        const Spacer(flex: 2),

                        // Bottom Disclaimer Note
                        Padding(
                          padding: const EdgeInsets.fromLTRB(28, 16, 28, 20),
                          child: Text(
                            'nfc_disclaimer'.tr,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xFF71717A),
                              height: 1.4,
                            ),
                          ),
                        ),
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
