import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Common page background. Plain white by default; set [showGlow] for a very
/// soft pink glow in two corners.
class CommonLuxuryBackground extends StatelessWidget {
  final Widget child;
  final bool showGlow;
  final bool safeArea;

  const CommonLuxuryBackground({
    super.key,
    required this.child,
    this.showGlow = false,
    this.safeArea = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: AppColors.white,
      child: Stack(
        children: [
          if (showGlow) ...const [
            Positioned(top: -140, right: -100, child: _Glow(size: 340)),
            Positioned(bottom: -160, left: -120, child: _Glow(size: 360)),
          ],
          safeArea ? SafeArea(child: child) : child,
        ],
      ),
    );
  }
}

class _Glow extends StatelessWidget {
  final double size;

  const _Glow({required this.size});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              AppColors.appPrimaryColor.withValues(alpha: 0.10),
              AppColors.appPrimaryColor.withValues(alpha: 0.0),
            ],
          ),
        ),
      ),
    );
  }
}
