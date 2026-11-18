import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../reusability/theme/app_colors.dart';

class ServiceInclusionData {
  final String title;
  final String tabLabel;
  final String image;
  final List<String> trainedTo;
  final List<String> notIncluded;

  const ServiceInclusionData({
    required this.title,
    required this.tabLabel,
    required this.image,
    required this.trainedTo,
    required this.notIncluded,
  });
}

void showWhatIsIncludedSheet(BuildContext context, {int initialIndex = 0}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => WhatIsIncludedSheet(initialIndex: initialIndex),
  );
}

class WhatIsIncludedSheet extends StatefulWidget {
  final int initialIndex;

  const WhatIsIncludedSheet({super.key, this.initialIndex = 0});

  @override
  State<WhatIsIncludedSheet> createState() => _WhatIsIncludedSheetState();
}

class _WhatIsIncludedSheetState extends State<WhatIsIncludedSheet> {
  late int _selectedIndex;
  final ScrollController _tabScrollController = ScrollController();

  static const List<ServiceInclusionData> _services = [
    ServiceInclusionData(
      title: 'House Cleaning',
      tabLabel: 'House\nCleaning',
      image: 'assets/images/everyday_cleaning.png',
      trainedTo: [
        'Sweep and mop accessible floors',
        'Dust and wipe furniture and wardrobes',
        'Dust reachable walls, fans, ceilings',
        'Change or rearrange existing bedding',
        'Dispose wet and dry household waste',
      ],
      notIncluded: [
        'Cleaning unsafe or inaccessible areas',
        'Any tasks involving ladders or working at height',
        'Moving heavy furniture or appliances',
        'Cleaning outside home areas',
        'Child, elderly, pet or medical care',
      ],
    ),
    ServiceInclusionData(
      title: 'Dusting & Wiping',
      tabLabel: 'Dusting &\nWiping',
      image: 'assets/images/dusting.png',
      trainedTo: [
        'Dusting shelves and furniture',
        'Wipe counters, tables & decor',
        'Clean window sills/grills',
        'Remove accessible cobwebs',
        'Clean appliance exteriors',
      ],
      notIncluded: [
        'Dusting ceilings or high areas',
        'Using unstable stools or ladders',
        'No chandeliers or fragile items',
        'No exterior grills/windows',
        'Stain removal or restoration',
      ],
    ),
    ServiceInclusionData(
      title: 'Bathroom Cleaning',
      tabLabel: 'Bathroom\nCleaning',
      image: 'assets/images/service_bathroom.png',
      trainedTo: [
        'Clean mirrors and reachable walls',
        'Clean WC (rim, seat, and lid)',
        'Scrub sinks and wipe fittings',
        'Mop and dry the bathroom floor',
        'Basic surface clean in bathroom',
      ],
      notIncluded: [
        'Hard stains, grouts or acid wash',
        'Cleaning ceilings and exhausts',
        'No drain unclogging/dismantling',
        'Handling biohazard waste',
        'No electrical or open wiring work',
      ],
    ),
    ServiceInclusionData(
      title: 'Wash, Fold & Arrange',
      tabLabel: 'Wash, Fold\n& Arrange',
      image: 'assets/images/service_laundry.png',
      trainedTo: [
        'Separate clothes into whites and colours',
        'Load detergent and run the machine',
        'Dry clothes on a line or rack',
        'Fold and arrange in cupboards',
        'Tidy the laundry area after work',
      ],
      notIncluded: [
        'Ironing or steaming clothes',
        'Handling biohazard-stained clothes',
        'Cleaning the washing machine or dryer',
        'Advanced stain treatments',
        'Hand washing bed sheets, or footwear',
      ],
    ),
    ServiceInclusionData(
      title: 'Cleaning Dishes',
      tabLabel: 'Cleaning\nDishes',
      image: 'assets/images/service_dishes.png',
      trainedTo: [
        'Wash regular household utensils',
        'Scrub and clean the kitchen sink',
        'Clean burners & wipe stove top',
        'Dispose wet/dry kitchen waste',
        'Leave sink area clean and dry',
      ],
      notIncluded: [
        'Chimney, degreasing or duct cleaning',
        'Cleaning inside of electrical appliances',
        'Heavy scrubbing of burnt/old deposits',
        'Handling broken glass/ sharp waste',
        'No specialised cookware handling',
      ],
    ),
    ServiceInclusionData(
      title: 'And many more',
      tabLabel: 'And many\nmore',
      image: 'assets/images/service_more.png',
      trainedTo: [
        'Clean reachable fans and cobwebs',
        'Basic kitchen prep (washing/chopping)',
        'Clean fridge',
        'Organising Wardrobes',
        'Clean kitchen slab and stove top',
        'Clean windows (interior areas)',
        'Change or rearrange existing bedding',
        'Arrange sofa cushions',
        'Arrange tabletops (dining or study)',
        'Clean and shine mirrors and taps',
        'Clean appliance exteriors',
      ],
      notIncluded: [],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex.clamp(0, _services.length - 1);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToTab(_selectedIndex);
    });
  }

  @override
  void dispose() {
    _tabScrollController.dispose();
    super.dispose();
  }

  void _scrollToTab(int index) {
    if (!_tabScrollController.hasClients) return;
    final target = (index * 135.0 - 30.0).clamp(
      0.0,
      _tabScrollController.position.maxScrollExtent,
    );
    _tabScrollController.animateTo(
      target,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final maxH = MediaQuery.of(context).size.height * 0.85;
    final current = _services[_selectedIndex];

    return Container(
      constraints: BoxConstraints(maxHeight: maxH),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        bottom: true,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top drag handle
            Center(
              child: Container(
                width: 44,
                height: 4,
                margin: const EdgeInsets.only(top: 12, bottom: 14),
                decoration: BoxDecoration(
                  color: const Color(0xFFD1D5DB),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),

            // Header: What is included ?
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'What is included ?',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF1E1E1E),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Horizontal Tab Bar
            SizedBox(
              height: 52,
              child: ListView.separated(
                controller: _tabScrollController,
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _services.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, i) {
                  final item = _services[i];
                  final isSelected = i == _selectedIndex;

                  return GestureDetector(
                    onTap: () {
                      setState(() => _selectedIndex = i);
                      _scrollToTab(i);
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.fromLTRB(8, 6, 14, 6),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFFFFF0F6)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected
                              ? AppColors.appPrimaryColor
                              : const Color(0xFFE5E7EB),
                          width: isSelected ? 1.5 : 1,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: Image.asset(
                              item.image,
                              width: 36,
                              height: 36,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                width: 36,
                                height: 36,
                                color: const Color(0xFFF3F4F6),
                                child: const Icon(
                                  Icons.cleaning_services_rounded,
                                  size: 18,
                                  color: Color(0xFF9CA3AF),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            item.tabLabel,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF1E1E1E),
                              height: 1.15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 8),

            // Scrollable Content (shrink-wraps to content height)
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Section 1: The expert is trained to
                    Text(
                      'The expert is trained to',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF1E1E1E),
                      ),
                    ),
                    const SizedBox(height: 16),
                    for (final item in current.trainedTo) ...[
                      Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              width: 18,
                              height: 18,
                              decoration: const BoxDecoration(
                                color: Color(0xFF0F9D58),
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: const Icon(
                                Icons.check_rounded,
                                size: 13,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                item,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xFF262626),
                                  height: 1.35,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],

                    // Section 2: What is not included (only if not empty)
                    if (current.notIncluded.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      Text(
                        'What is not included',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF1E1E1E),
                        ),
                      ),
                      const SizedBox(height: 16),
                      for (final item in current.notIncluded) ...[
                        Padding(
                          padding: const EdgeInsets.only(bottom: 14),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                width: 18,
                                height: 18,
                                decoration: const BoxDecoration(
                                  color: Color(0xFFEA580C),
                                  shape: BoxShape.circle,
                                ),
                                alignment: Alignment.center,
                                child: const Icon(
                                  Icons.close_rounded,
                                  size: 13,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  item,
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xFF262626),
                                    height: 1.35,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],

                    const SizedBox(height: 14),

                    // Equipments note card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF9FAFB),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: const Color(0xFFF0F1F3)),
                      ),
                      child: Row(
                        children: [
                          const _CleaningEquipmentIcon(size: 32),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Please provide all necessary equipments for the expert',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF374151),
                                height: 1.25,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CleaningEquipmentIcon extends StatelessWidget {
  final double size;

  const _CleaningEquipmentIcon({this.size = 32});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(size: Size(size, size), painter: _EquipmentPainter());
  }
}

class _EquipmentPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final strokePaint = Paint()
      ..color = const Color(0xFF6B7280)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fillPaint = Paint()
      ..color = const Color(0xFFF3F4F6)
      ..style = PaintingStyle.fill;

    final w = size.width;
    final h = size.height;

    // Bucket body (tapered trapezoid on the left)
    final bucketPath = Path();
    bucketPath.moveTo(w * 0.16, h * 0.52);
    bucketPath.lineTo(w * 0.52, h * 0.52);
    bucketPath.lineTo(w * 0.48, h * 0.92);
    bucketPath.quadraticBezierTo(w * 0.47, h * 0.95, w * 0.42, h * 0.95);
    bucketPath.lineTo(w * 0.26, h * 0.95);
    bucketPath.quadraticBezierTo(w * 0.21, h * 0.95, w * 0.20, h * 0.92);
    bucketPath.close();

    canvas.drawPath(bucketPath, fillPaint);
    canvas.drawPath(bucketPath, strokePaint);

    // Bucket top rim
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(w * 0.13, h * 0.48, w * 0.55, h * 0.54),
        const Radius.circular(2),
      ),
      strokePaint,
    );

    // Mop handle extending out of bucket upwards to the right
    canvas.drawLine(
      Offset(w * 0.34, h * 0.50),
      Offset(w * 0.46, h * 0.14),
      strokePaint,
    );

    // Mop top cap/handle grip
    canvas.drawLine(
      Offset(w * 0.42, h * 0.16),
      Offset(w * 0.50, h * 0.12),
      strokePaint,
    );

    // Spray bottle on right
    final bottlePath = Path();
    bottlePath.moveTo(w * 0.62, h * 0.62);
    bottlePath.lineTo(w * 0.62, h * 0.94);
    bottlePath.lineTo(w * 0.82, h * 0.94);
    bottlePath.lineTo(w * 0.82, h * 0.62);
    bottlePath.lineTo(w * 0.76, h * 0.52);
    bottlePath.lineTo(w * 0.68, h * 0.52);
    bottlePath.close();

    canvas.drawPath(bottlePath, fillPaint);
    canvas.drawPath(bottlePath, strokePaint);

    // Spray bottle neck & nozzle
    canvas.drawLine(
      Offset(w * 0.72, h * 0.52),
      Offset(w * 0.72, h * 0.42),
      strokePaint,
    );
    canvas.drawLine(
      Offset(w * 0.66, h * 0.42),
      Offset(w * 0.80, h * 0.42),
      strokePaint,
    );
    canvas.drawLine(
      Offset(w * 0.66, h * 0.42),
      Offset(w * 0.62, h * 0.46),
      strokePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
