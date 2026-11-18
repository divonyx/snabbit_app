import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../dashboard/controller/dashboard_controller.dart';
import '../controller/home_controller.dart';
import 'serviceable_home_view.dart' show showSavedAddressSheet;

class FavoriteView extends StatelessWidget {
  const FavoriteView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.isRegistered<HomeController>()
        ? Get.find<HomeController>()
        : Get.put(HomeController());

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            // Dark Brown Hero Top Section with Convex Curved Bottom
            ClipPath(
              clipper: _BottomCurveClipper(),
              child: Container(
                width: double.infinity,
                color: const Color(0xFF221711),
                child: SafeArea(
                  bottom: false,
                  child: Column(
                    children: [
                      // Top Navigation Bar
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                        child: Row(
                          children: [
                            GestureDetector(
                              onTap: () => Navigator.pop(context),
                              behavior: HitTestBehavior.opaque,
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                child: const Icon(
                                  Icons.arrow_back_rounded,
                                  color: Colors.white,
                                  size: 24,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            // Selected Location: title and subtitle side-by-side
                            Expanded(
                              child: InkWell(
                                onTap: () => showSavedAddressSheet(controller),
                                borderRadius: BorderRadius.circular(8),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 4),
                                  child: Obx(() {
                                    final title = controller.addressTitle.value;
                                    final sub = controller.addressSubtitle.value;
                                    final displayTitle =
                                        title.isEmpty ? 'location'.tr : title;
                                    return Row(
                                      children: [
                                        Text(
                                          displayTitle,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: GoogleFonts.plusJakartaSans(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w700,
                                            color: Colors.white,
                                          ),
                                        ),
                                        if (sub.isNotEmpty) ...[
                                          const SizedBox(width: 6),
                                          Flexible(
                                            child: Text(
                                              sub,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: GoogleFonts.plusJakartaSans(
                                                fontSize: 14,
                                                color: Colors.white70,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ),
                                        ],
                                        const SizedBox(width: 2),
                                        const Icon(
                                          Icons.arrow_drop_down_rounded,
                                          size: 24,
                                          color: Colors.white,
                                        ),
                                      ],
                                    );
                                  }),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),

                      // "favorite" Title with Shimmer Gleam Effect
                      const _ShimmeringFavoriteText(),
                      const SizedBox(height: 16),

                      // Banner Card with 3 favorite experts
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 22),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.asset(
                            'assets/images/3favotite_experts.png',
                            fit: BoxFit.contain,
                            errorBuilder: (_, __, ___) => Image.asset(
                              'assets/images/3favorite_experts.png',
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 48),
                    ],
                  ),
                ),
              ),
            ),

            // White Bottom Section
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                  child: Column(
                    children: [
                      // Circular graphic with partner pointing to smartphone
                      SizedBox(
                        width: 140,
                        height: 140,
                        child: Image.asset(
                          'assets/images/favorite_expert.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Title
                      Text(
                        'Book your first service to\nunlock favourites',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF1E1E1E),
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // "Book now" Button -> Go to My Bookings
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                          if (Get.isRegistered<DashboardController>()) {
                            Get.find<DashboardController>().changeTab(1);
                          } else {
                            final d = Get.put(DashboardController());
                            d.changeTab(1);
                          }
                        },
                        behavior: HitTestBehavior.opaque,
                        child: Container(
                          width: 140,
                          height: 46,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: const Color(0xFF262626),
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.08),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Text(
                            'Book now',
                            style: GoogleFonts.plusJakartaSans(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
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

class _ShimmeringFavoriteText extends StatefulWidget {
  const _ShimmeringFavoriteText();

  @override
  State<_ShimmeringFavoriteText> createState() => _ShimmeringFavoriteTextState();
}

class _ShimmeringFavoriteTextState extends State<_ShimmeringFavoriteText>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _isShimmerActive = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    // Run shimmer effect ONCE when page opens, after transition finishes
    Future.delayed(const Duration(milliseconds: 300), () {
      if (!mounted) return;
      setState(() => _isShimmerActive = true);
      _controller.forward().then((_) {
        if (mounted) {
          setState(() => _isShimmerActive = false);
        }
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isShimmerActive) {
      return AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final t = _controller.value;
          return ShaderMask(
            blendMode: BlendMode.srcIn,
            shaderCallback: (bounds) {
              return LinearGradient(
                begin: Alignment(-2.5 + t * 5.0, -1.0),
                end: Alignment(-0.5 + t * 5.0, 1.0),
                colors: const [
                  Color(0xFFF39324), // Caramel gold
                  Color(0xFFD46A12), // Rich amber
                  Color(0xFFFFE8B2), // Gleam sheen
                  Color(0xFFFFFDF5), // Bright shine peak
                  Color(0xFFFFE8B2), // Gleam sheen
                  Color(0xFFD46A12), // Rich amber
                  Color(0xFFBA5408), // Deep bronze
                ],
                stops: const [0.0, 0.35, 0.46, 0.50, 0.54, 0.65, 1.0],
              ).createShader(bounds);
            },
            child: _buildText(),
          );
        },
      );
    }

    // Default static state (exact gradient color from provided image)
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) {
        return const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFF39324), // Caramel gold
            Color(0xFFBA5408), // Deep bronze amber
          ],
        ).createShader(bounds);
      },
      child: _buildText(),
    );
  }

  Widget _buildText() {
    return Text(
      'favorite',
      style: GoogleFonts.plusJakartaSans(
        fontSize: 50,
        fontWeight: FontWeight.w900,
        fontStyle: FontStyle.italic,
        letterSpacing: -1.2,
        color: const Color(0xFFF39324),
      ),
    );
  }
}

class _BottomCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 35);
    path.quadraticBezierTo(
      size.width * 0.5,
      size.height,
      size.width,
      size.height - 35,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
