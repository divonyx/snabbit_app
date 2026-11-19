import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../reusability/theme/app_colors.dart';
import '../../../../reusability/utils/utils.dart';
import '../../../routes/app_pages.dart';
import '../../home/controller/home_controller.dart';

/// Saved Address bottom sheet matching the exact design of the app.
class SavedAddressSheet extends StatefulWidget {
  const SavedAddressSheet({super.key});

  static Future<void> show([BuildContext? context]) async {
    final ctx = context ?? Get.context;
    if (ctx == null) return;
    await showModalBottomSheet(
      context: ctx,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (_) => const SavedAddressSheet(),
    );
  }

  @override
  State<SavedAddressSheet> createState() => _SavedAddressSheetState();
}

class _SavedAddressSheetState extends State<SavedAddressSheet> {
  List<Map<String, dynamic>> _addresses = [];
  String _selectedId = '';

  @override
  void initState() {
    super.initState();
    _loadAddresses();
  }

  void _loadAddresses() {
    final all = Utils().getSavedAddresses();
    setState(() {
      _addresses = all;
      _selectedId = Utils().getSelectedAddressId();
    });
  }

  void _navigateToAddAddress() {
    Get.back();
    Get.toNamed(
      Routes.LOCATION,
      arguments: {'fromHome': true, 'addAddress': true},
    );
  }

  void _selectAddress(String id) {
    if (Get.isRegistered<HomeController>()) {
      Get.find<HomeController>().selectAddress(id);
    } else {
      Utils().selectSavedAddress(id);
      Get.back();
    }
  }

  @override
  Widget build(BuildContext context) {
    // If there is only fallback or no explicit addresses
    final hasAddresses = _addresses.isNotEmpty &&
        _addresses.any((a) => (a['address'] ?? '').toString().trim().isNotEmpty);

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header: Saved Address + "+ Add address" outline button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Saved Address',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF1E293B),
                    ),
                  ),
                  InkWell(
                    onTap: _navigateToAddAddress,
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: const Color(0xFFE2E8F0),
                          width: 1.2,
                        ),
                      ),
                      child: Text(
                        '+ Add address',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF334155),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Content: List or Empty Illustration
              if (!hasAddresses)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const _FoldedMapIllustration(),
                      const SizedBox(height: 24),
                      Text(
                        'No saved addresses',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF1E293B),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Text(
                          'Add an address to make your booking experience faster and easier.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w400,
                            color: const Color(0xFF64748B),
                            height: 1.4,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                )
              else
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: MediaQuery.of(context).size.height * 0.45,
                  ),
                  child: ListView.separated(
                    shrinkWrap: true,
                    physics: const BouncingScrollPhysics(),
                    itemCount: _addresses.length,
                    separatorBuilder: (_, __) => const Divider(
                      height: 1,
                      thickness: 1,
                      color: Color(0xFFF1F5F9),
                    ),
                    itemBuilder: (context, index) {
                      final item = _addresses[index];
                      final id = (item['id'] ?? '').toString();
                      final isSelected = id == _selectedId;
                      final label = (item['label'] ?? 'Address').toString();
                      final addr = (item['address'] ?? '').toString();
                      final flat = (item['flat'] ?? '').toString();

                      return InkWell(
                        onTap: () => _selectAddress(id),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                label.toLowerCase() == 'home'
                                    ? Icons.home_rounded
                                    : label.toLowerCase() == 'work'
                                        ? Icons.work_rounded
                                        : Icons.location_on_rounded,
                                color: isSelected
                                    ? AppColors.appPrimaryColor
                                    : const Color(0xFF64748B),
                                size: 22,
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      label.isEmpty ? 'Address' : label,
                                      style: GoogleFonts.plusJakartaSans(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        color: const Color(0xFF1E293B),
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      flat.isNotEmpty ? '$flat, $addr' : addr,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.plusJakartaSans(
                                        fontSize: 13,
                                        color: const Color(0xFF64748B),
                                        height: 1.3,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (isSelected)
                                const Icon(
                                  Icons.check_circle_rounded,
                                  color: AppColors.appPrimaryColor,
                                  size: 20,
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

              const SizedBox(height: 16),

              // Bottom "Add address" Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _navigateToAddAddress,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.appPrimaryColor,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Add address',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Custom-crafted Folded Pink Map with location pin in front
/// Exactly matches the illustration in the screenshot.
class _FoldedMapIllustration extends StatelessWidget {
  const _FoldedMapIllustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 130,
      height: 100,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          // The 3-panel folded map
          CustomPaint(
            size: const Size(100, 75),
            painter: _FoldedMapPainter(),
          ),

          // Pink location pin on top center-right
          Positioned(
            bottom: 6,
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFFFF5C99),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2.5),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFF1778).withOpacity(0.25),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Center(
                child: Container(
                  width: 14,
                  height: 14,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FoldedMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final pW = w / 3;

    // Panel 1 (Left): tilted down-right
    final path1 = Path()
      ..moveTo(0, 8)
      ..lineTo(pW, 0)
      ..lineTo(pW, h - 8)
      ..lineTo(0, h)
      ..close();

    final paint1 = Paint()
      ..color = const Color(0xFFFF85B2)
      ..style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(0, 4, pW, h - 4), const Radius.circular(8)),
      paint1,
    );

    // Panel 2 (Middle)
    final paint2 = Paint()
      ..color = const Color(0xFFFFA5C8)
      ..style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(pW + 2, 0, pW, h), const Radius.circular(8)),
      paint2,
    );

    // Panel 3 (Right)
    final paint3 = Paint()
      ..color = const Color(0xFFFF70A4)
      ..style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(pW * 2 + 4, 4, pW, h - 4), const Radius.circular(8)),
      paint3,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
