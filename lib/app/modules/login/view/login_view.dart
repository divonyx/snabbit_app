import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../reusability/theme/app_colors.dart';
import '../../../../reusability/theme/app_textstyle.dart';
import '../../../../reusability/widgets/service_cards_header.dart';
import '../controller/login_controller.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView>
    with SingleTickerProviderStateMixin {
  late final LoginController controller;
  late final AnimationController _animController;
  late final Animation<Offset> _bottomSlideAnim;
  late final Animation<double> _bottomFadeAnim;

  @override
  void initState() {
    super.initState();
    controller = Get.isRegistered<LoginController>()
        ? Get.find<LoginController>()
        : Get.put(LoginController());

    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _bottomSlideAnim = Tween<Offset>(
      begin: const Offset(0, 0.16),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _animController,
        curve: const Interval(0.10, 1.0, curve: Curves.easeOutCubic),
      ),
    );

    _bottomFadeAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animController,
        curve: const Interval(0.10, 0.65, curve: Curves.easeIn),
      ),
    );

    // Start smoothly right after first frame renders with pre-cached images
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _animController.forward(from: 0.0);
      }
    });
  }

  @override
  void reassemble() {
    super.reassemble();
    // Replay animation whenever developer presses Hot Reload ('r')!
    _animController.forward(from: 0.0);
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    final isKeyboardOpen = bottomInset > 0;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        resizeToAvoidBottomInset: true,
        body: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          behavior: HitTestBehavior.opaque,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final availableH = constraints.maxHeight;
              final screenW = MediaQuery.of(context).size.width;

              // Header height matching ServiceCardsHeader calculation
              final cardW = screenW * 0.565;
              final cardH = cardW * 0.94;
              final gap = screenW * 0.048;
              final centerTop = -cardH * 0.16;
              final headerH = (cardH * 2) + gap + centerTop;

              // Fixed heights of bottom elements
              const logoAndTaglineH = 50.0 + 6.0 + 24.0; // Snabbit + gap + Tagline
              const inputsAndButtonH = 54.0 + 16.0 + 54.0; // Phone box + gap + Proceed button
              const termsH = 38.0;
              final bottomPad = MediaQuery.of(context).padding.bottom + 10.0;
              final fixedTotal = headerH + logoAndTaglineH + inputsAndButtonH + termsH + bottomPad;

              // Calculate proportional gaps when keyboard is closed
              final extra = availableH - fixedTotal;
              final double gap1; // between header and Snabbit
              final double gap2; // between Tagline and Phone Field
              final double gap3; // between Proceed button and Terms

              if (extra > 0 && !isKeyboardOpen) {
                gap1 = (extra * 0.28).clamp(16.0, 36.0);
                gap2 = (extra * 0.38).clamp(20.0, 56.0);
                gap3 = (extra * 0.34).clamp(18.0, 52.0);
              } else {
                gap1 = 20.0;
                gap2 = 24.0;
                gap3 = 20.0;
              }

              // Always maintain the EXACT SAME SingleChildScrollView tree
              // so the TextField is NEVER unmounted, keeping the keyboard open!
              return SingleChildScrollView(
                keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                physics: isKeyboardOpen
                    ? const ClampingScrollPhysics()
                    : const ClampingScrollPhysics(),
                child: Column(
                  children: [
                    ServiceCardsHeader(animController: _animController),
                    SlideTransition(
                      position: _bottomSlideAnim,
                      child: FadeTransition(
                        opacity: _bottomFadeAnim,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            children: [
                              SizedBox(height: gap1),
                              Text(
                                'Snabbit',
                                style: AppTextStyle.brandLogo(size: 52),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'tagline'.tr,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xFF222222),
                                ),
                              ),
                              SizedBox(height: gap2),
                              Row(
                                children: [
                                  _CountryPicker(controller: controller),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: _PhoneField(controller: controller),
                                  ),
                                ],
                              ),
                              Obx(
                                () => controller.phoneError.value.isNotEmpty
                                    ? Padding(
                                        padding: const EdgeInsets.only(
                                          top: 6,
                                          left: 4,
                                        ),
                                        child: Align(
                                          alignment: Alignment.centerLeft,
                                          child: Text(
                                            controller.phoneError.value,
                                            style: GoogleFonts.plusJakartaSans(
                                              fontSize: 12.5,
                                              fontWeight: FontWeight.w500,
                                              color: const Color(0xFFE11D48),
                                            ),
                                          ),
                                        ),
                                      )
                                    : const SizedBox.shrink(),
                              ),
                              const SizedBox(height: 16),
                              _ProceedButton(controller: controller),
                              SizedBox(height: gap3),
                              const _TermsText(),
                              SizedBox(height: bottomPad),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Country picker (flag + dropdown arrow)
// ---------------------------------------------------------------------------
class _CountryPicker extends StatelessWidget {
  final LoginController controller;

  const _CountryPicker({required this.controller});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<Country>(
      padding: EdgeInsets.zero,
      offset: const Offset(0, 58),
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFFE5E7EB), width: 1.2),
      ),
      constraints: const BoxConstraints(minWidth: 220, maxHeight: 320),
      onOpened: () => FocusManager.instance.primaryFocus?.unfocus(),
      onSelected: controller.selectCountry,
      itemBuilder: (context) {
        return LoginController.countries.map((country) {
          final isSelected =
              country.code == controller.selectedCountry.value.code;
          return PopupMenuItem<Country>(
            value: country,
            child: Row(
              children: [
                Text(country.flag, style: const TextStyle(fontSize: 20)),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    country.name,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w400,
                      color: isSelected
                          ? AppColors.appPrimaryColor
                          : const Color(0xFF1E1E1E),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  country.dialCode,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    color: const Color(0xFF757575),
                  ),
                ),
              ],
            ),
          );
        }).toList();
      },
      child: Container(
        height: 54,
        width: 74,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE5E7EB), width: 1.5),
        ),
        child: Obx(
          () => Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                controller.selectedCountry.value.flag,
                style: const TextStyle(fontSize: 22),
              ),
              const SizedBox(width: 2),
              const Icon(
                Icons.arrow_drop_down_rounded,
                size: 20,
                color: Color(0xFF616161),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Phone number field
// ---------------------------------------------------------------------------
class _PhoneField extends StatelessWidget {
  final LoginController controller;

  const _PhoneField({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        height: 54,
        padding: const EdgeInsets.only(left: 16, right: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: controller.phoneError.value.isNotEmpty
                ? const Color(0xFFE11D48)
                : const Color(0xFFE5E7EB),
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Text(
              controller.selectedCountry.value.dialCode,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF222222),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: controller.phoneController,
                focusNode: controller.focusNode,
                onChanged: controller.onPhoneChanged,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => controller.onProceed(),
                cursorColor: AppColors.appPrimaryColor,
                inputFormatters: controller.phoneInputFormatters,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF222222),
                ),
                decoration: InputDecoration(
                  isDense: true,
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                  hintText: 'enter_mobile_number'.tr,
                  hintStyle: GoogleFonts.plusJakartaSans(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFFB0B0B0),
                  ),
                ),
              ),
            ),
            if (controller.phone.value.isNotEmpty)
              GestureDetector(
                onTap: controller.clearPhone,
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: const BoxDecoration(
                    color: Color(0xFFEDEDED),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.close_rounded,
                    size: 14,
                    color: Color(0xFF757575),
                  ),
                ),
              )
            else
              const SizedBox(width: 4),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Proceed button (always clickable so taps trigger validation)
// ---------------------------------------------------------------------------
class _ProceedButton extends StatelessWidget {
  final LoginController controller;

  const _ProceedButton({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final enabled = controller.isValid;
      return GestureDetector(
        onTap: controller.onProceed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 54,
          width: double.infinity,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: enabled
                ? AppColors.appPrimaryColor
                : const Color(0xFFFFC4DC),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            'proceed'.tr,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      );
    });
  }
}

// ---------------------------------------------------------------------------
// Terms & privacy footer
// ---------------------------------------------------------------------------
class _TermsText extends StatelessWidget {
  const _TermsText();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'terms_prefix'.tr,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: const Color(0xFF8A8A8A),
          ),
        ),
        const SizedBox(height: 3),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'terms_of_use'.tr,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF222222),
                  decoration: TextDecoration.underline,
                ),
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    // Open terms page
                  },
              ),
              TextSpan(
                text: ' & ',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF8A8A8A),
                ),
              ),
              TextSpan(
                text: 'privacy_policy'.tr,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF222222),
                  decoration: TextDecoration.underline,
                ),
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    // Open privacy policy
                  },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
