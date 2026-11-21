import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../reusability/shared/app_button.dart';
import '../../../../reusability/theme/app_colors.dart';
import '../../../../reusability/theme/app_textstyle.dart';
import '../controller/location_controller.dart';

class LocationView extends GetView<LocationController> {
  const LocationView({super.key});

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
        backgroundColor: AppColors.white,
        resizeToAvoidBottomInset: false,
        body: Column(
          children: [
         
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(28),
                ),
                child: Stack(
                  children: [
                    Positioned.fill(child: _MapLayer(controller: controller)),
                    _CenterPin(controller: controller),
                    Positioned(
                      right: 16,
                      bottom: 10,
                      child: _BottomRightControls(controller: controller),
                    ),
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      child: _SearchSection(controller: controller),
                    ),
                  ],
                ),
              ),
            ),
            _ConfirmSheet(controller: controller),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// OpenStreetMap
// ---------------------------------------------------------------------------
class _MapLayer extends StatelessWidget {
  final LocationController controller;

  const _MapLayer({required this.controller});

  @override
  Widget build(BuildContext context) {
    return FlutterMap(
      mapController: controller.mapController,
      options: MapOptions(
        initialCenter: controller.initialCenter,
        initialZoom: LocationController.defaultZoom,
        minZoom: 4,
        maxZoom: 19,
        backgroundColor: AppColors.mapBackground,
        interactionOptions: InteractionOptions(
          flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
        ),
        onMapReady: controller.onMapReady,
        onPositionChanged: controller.onPositionChanged,
        onTap: (_, __) => FocusManager.instance.primaryFocus?.unfocus(),
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          // Must match your applicationId (android/app/build.gradle).
          userAgentPackageName: 'com.example.snabbit_app',
          maxZoom: 19,
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Fixed pin in the centre of the map: bubble + stem + dot
// The DOT is exactly at the map centre (= selected location).
// ---------------------------------------------------------------------------
class _CenterPin extends StatelessWidget {
  final LocationController controller;

  const _CenterPin({required this.controller});

  static const double _bubbleH = 44;
  static const double _triangleH = 10;
  static const double _stemH = 14;
  static const double _ringD = 48;

  // Column is centred, so move it up until the ring centre sits on the centre.
  static const double _baseShift =
      -((_bubbleH + _triangleH + _stemH + _ringD) / 2 - _ringD / 2);

  @override
  Widget build(BuildContext context) {
    final bubbleColor = Color.lerp(
      AppColors.pinGradientStart,
      AppColors.pinGradientEnd,
      0.5,
    )!;

    return Positioned.fill(
      child: IgnorePointer(
        child: Center(
          child: Obx(
            () => TweenAnimationBuilder<double>(
              tween: Tween<double>(
                end: controller.isMoving.value ? -10.0 : 0.0,
              ),
              duration: const Duration(milliseconds: 150),
              builder: (context, dy, child) => Transform.translate(
                offset: Offset(0, _baseShift + dy),
                child: child,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: _bubbleH,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      gradient: const LinearGradient(
                        colors: [
                          AppColors.pinGradientStart,
                          AppColors.pinGradientEnd,
                        ],
                      ),
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Obx(
                        () => Text(
                          controller.displayTitle,
                          maxLines: 1,
                          style: AppTextStyle.size16SemiBoldWhiteText.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                  CustomPaint(
                    size: const Size(18, _triangleH),
                    painter: _TrianglePainter(bubbleColor),
                  ),
                  Container(
                    width: 3,
                    height: _stemH,
                    color: AppColors.appPrimaryColor,
                  ),
                  Container(
                    width: _ringD,
                    height: _ringD,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.appPrimaryColor.withValues(alpha: 0.2),
                    ),
                    child: Center(
                      child: Container(
                        width: 28,
                        height: 28,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.appPrimaryColor,
                        ),
                        child: Center(
                          child: Container(
                            width: 10,
                            height: 10,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TrianglePainter extends CustomPainter {
  final Color color;

  const _TrianglePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width / 2, size.height)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _TrianglePainter oldDelegate) =>
      oldDelegate.color != color;
}

// ---------------------------------------------------------------------------
// Top bar: back button + tappable search bar (goes back to the search screen)
// ---------------------------------------------------------------------------
List<BoxShadow> get _softShadow => [
  BoxShadow(
    color: Colors.black.withValues(alpha: 0.10),
    blurRadius: 12,
    offset: const Offset(0, 3),
  ),
];

class _SearchSection extends StatelessWidget {
  final LocationController controller;

  const _SearchSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
        child: Row(
          children: [
            GestureDetector(
              onTap: controller.onBack,
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: _softShadow,
                ),
                child: const Icon(
                  Icons.arrow_back,
                  color: AppColors.appTextDark,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: GestureDetector(
                onTap: controller.onSearchTap,
                child: Container(
                  height: 56,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: _softShadow,
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.search_rounded,
                        size: 26,
                        color: AppColors.iconGrey,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'search_area_address'.tr,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyle.size16MediumAppBlackText.copyWith(
                            color: AppColors.hintColor,
                          ),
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
    );
  }
}

// ---------------------------------------------------------------------------
// "Current Location" button + OSM credit (bottom-right of the map)
// ---------------------------------------------------------------------------
class _BottomRightControls extends StatelessWidget {
  final LocationController controller;

  const _BottomRightControls({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Material(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14),
          elevation: 3,
          shadowColor: Colors.black.withValues(alpha: 0.25),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => controller.useCurrentLocation(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Obx(
                    () => controller.isLocating.value
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.5,
                              color: AppColors.appPrimaryColor,
                            ),
                          )
                        : const Icon(
                            Icons.my_location_rounded,
                            color: AppColors.appPrimaryColor,
                            size: 24,
                          ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'current_location'.tr,
                    style: AppTextStyle.size16MediumAppBlackText,
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.75),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            '© OpenStreetMap contributors',
            style: AppTextStyle.size12RegularAppBlackText,
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Bottom sheet: address + Confirm Location
// ---------------------------------------------------------------------------
class _ConfirmSheet extends StatelessWidget {
  final LocationController controller;

  const _ConfirmSheet({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _DistanceBanner(controller: controller),
        _SheetBody(controller: controller),
      ],
    );
  }
}

/// "Your current location is 245.3km away" (only when the pin is far).
class _DistanceBanner extends StatelessWidget {
  final LocationController controller;

  const _DistanceBanner({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final km = controller.distanceKm.value;
      if (km == null || km < 0.5) return const SizedBox.shrink();
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        decoration: const BoxDecoration(
          color: Color(0xFFFDE7F0),
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Text(
          'current_location_away'.trParams({'d': km.toStringAsFixed(1)}),
          textAlign: TextAlign.center,
          style: AppTextStyle.size16MediumAppBlackText.copyWith(
            color: AppColors.appPrimaryColor,
            fontWeight: FontWeight.w400,
          ),
        ),
      );
    });
  }
}

class _SheetBody extends StatelessWidget {
  final LocationController controller;

  const _SheetBody({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.white,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.location_on_rounded,
                    color: AppColors.appPrimaryColor,
                    size: 22,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'confirm_location'.tr,
                    style: AppTextStyle.size16MediumAppBlackText.copyWith(
                      color: AppColors.appPrimaryColor,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Obx(() {
                final t = controller.displayTitle;
                if (t.isEmpty || t == 'move_pin'.tr) {
                  return const SizedBox.shrink();
                }
                return Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(
                    t,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF1E1E1E),
                    ),
                  ),
                );
              }),
              SizedBox(
                height: 42,
                width: double.infinity,
                child: Obx(() {
                  final String text = controller.isMoving.value
                      ? 'move_pin'.tr
                      : controller.isAddressLoading.value
                      ? 'fetching_address'.tr
                      : controller.address.value.isEmpty
                      ? 'move_pin'.tr
                      : controller.address.value;
                  return Text(
                    text,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.size14RegularAppBlackText.copyWith(
                      color: AppColors.textMuted,
                      height: 1.35,
                    ),
                  );
                }),
              ),
              const SizedBox(height: 14),
              Obx(
                () => AppButton(
                  text: 'confirm_location'.tr,
                  isDisabled: !controller.canConfirm,
                  onPressed: controller.onConfirm,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
