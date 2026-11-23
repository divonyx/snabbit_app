import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../reusability/shared/app_snackbar.dart';
import '../../../../reusability/theme/app_colors.dart';
import '../../../../reusability/utils/utils.dart';
import '../../../routes/app_pages.dart';
import 'one_time_offer_sheet.dart';

class InstantDuration {
  final String label;
  final int price;
  final int originalPrice;

  const InstantDuration(this.label, this.price, this.originalPrice);
}

void showInstantSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const InstantSheet(),
  );
}

class InstantSheet extends StatefulWidget {
  const InstantSheet({super.key});

  @override
  State<InstantSheet> createState() => _InstantSheetState();
}

class _InstantSheetState extends State<InstantSheet> {
  int _selectedDurationIndex = 0;
  bool _starterPackAdded = false;

  final List<InstantDuration> _durations = const [
    InstantDuration('60 min', 109, 199),
    InstantDuration('90 min', 189, 299),
    InstantDuration('2 hrs', 219, 399),
    InstantDuration('2.5 hrs', 269, 499),
    InstantDuration('3 hrs', 319, 599),
    InstantDuration('3.5 hrs', 369, 689),
    InstantDuration('4 hrs', 419, 799),
  ];

  final LatLng _center = const LatLng(12.9141, 77.6411);

  final List<LatLng> _workerPins = const [
    LatLng(12.9170, 77.6430),
    LatLng(12.9120, 77.6390),
    LatLng(12.9155, 77.6460),
    LatLng(12.9105, 77.6440),
    LatLng(12.9180, 77.6380),
  ];

  @override
  Widget build(BuildContext context) {
    final selectedItem = _durations[_selectedDurationIndex];

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          Positioned.fill(
            child: FlutterMap(
              options: MapOptions(initialCenter: _center, initialZoom: 15.5),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.example.snabbit_app',
                ),
                MarkerLayer(
                  markers: [
                    Marker(
                      point: _center,
                      width: 44,
                      height: 44,
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.appPrimaryColor.withOpacity(0.25),
                        ),
                        child: Center(
                          child: Container(
                            width: 18,
                            height: 18,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.appPrimaryColor,
                            ),
                          ),
                        ),
                      ),
                    ),

                    for (final pin in _workerPins)
                      Marker(
                        point: pin,
                        width: 38,
                        height: 38,
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.15),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.person_pin_circle_rounded,
                              size: 28,
                              color: AppColors.appPrimaryColor,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),

          Positioned(
            top: MediaQuery.of(context).padding.top + 12,
            left: 16,
            right: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.12),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.arrow_back_rounded,
                      size: 22,
                      color: Color(0xFF222222),
                    ),
                  ),
                ),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.12),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.card_giftcard_rounded,
                        size: 20,
                        color: AppColors.appPrimaryColor,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '₹200',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.appPrimaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x1A000000),
                    blurRadius: 16,
                    offset: Offset(0, -4),
                  ),
                ],
              ),
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.bolt_rounded,
                            color: AppColors.appPrimaryColor,
                            size: 28,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '8 min',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: AppColors.appPrimaryColor,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),

                      Text(
                        'select_duration'.tr,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF1F1F1F),
                        ),
                      ),
                      const SizedBox(height: 14),

                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _durations.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              mainAxisSpacing: 10,
                              crossAxisSpacing: 10,
                              childAspectRatio: 1.4,
                            ),
                        itemBuilder: (context, i) {
                          final item = _durations[i];
                          final isSelected = _selectedDurationIndex == i;

                          return GestureDetector(
                            onTap: () =>
                                setState(() => _selectedDurationIndex = i),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 180),
                              padding: const EdgeInsets.all(8),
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
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    item.label,
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 13,
                                      fontWeight: isSelected
                                          ? FontWeight.w700
                                          : FontWeight.w600,
                                      color: const Color(0xFF1F1F1F),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        '₹${item.price}',
                                        style: GoogleFonts.plusJakartaSans(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w700,
                                          color: const Color(0xFF1F1F1F),
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        '₹${item.originalPrice}',
                                        style: GoogleFonts.plusJakartaSans(
                                          fontSize: 11,
                                          color: const Color(0xFF9E9E9E),
                                          decoration:
                                              TextDecoration.lineThrough,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 16),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF0F6),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: const Color(0xFFFFD1E3)),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.appPrimaryColor,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                'starter_pack_badge'.tr,
                                textAlign: TextAlign.center,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 9,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                  height: 1.1,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                onTap: () => showOneTimeOfferSheet(context),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'two_visits_offer'.tr,
                                      style: GoogleFonts.plusJakartaSans(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: const Color(0xFF1E1E1E),
                                      ),
                                    ),
                                    Text(
                                      'two_visits_sub'.tr,
                                      style: GoogleFonts.plusJakartaSans(
                                        fontSize: 12,
                                        color: const Color(0xFF6B7280),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                setState(
                                  () => _starterPackAdded = !_starterPackAdded,
                                );
                                AppSnackbar.success(
                                  _starterPackAdded
                                      ? 'starter_pack_added'.tr
                                      : 'starter_pack_removed'.tr,
                                );
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: _starterPackAdded
                                      ? AppColors.appPrimaryColor
                                      : const Color(0xFF1E1E1E),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  _starterPackAdded ? 'added'.tr : 'add'.tr,
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '₹${selectedItem.price + (_starterPackAdded ? 99 : 0)}',
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w800,
                                  color: const Color(0xFF1E1E1E),
                                ),
                              ),
                              Text(
                                'total_amount'.tr,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 12,
                                  color: const Color(0xFF6B7280),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(width: 24),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.pop(context);
                                final addr = Utils().getAddressLines();
                                final fullAddr = Utils().getAddress();

                                Get.toNamed(
                                  Routes.BOOKING_CHECKOUT,
                                  arguments: {
                                    'date': 'Today',
                                    'slot': 'in 8 min',
                                    'time': 'in 8 min',
                                    'duration': selectedItem.label,
                                    'durationLabel': selectedItem.label,
                                    'servicePrice': selectedItem.price.toDouble(),
                                    'originalPrice': selectedItem.originalPrice.toDouble(),
                                    'starterPackAdded': _starterPackAdded,
                                    'addressTitle': addr.title.isEmpty ? 'home' : addr.title,
                                    'addressSubtitle': addr.subtitle.isEmpty ? '1b, xxx' : addr.subtitle,
                                    'fullAddress': fullAddr,
                                  },
                                );
                              },
                              child: Container(
                                height: 52,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: AppColors.appPrimaryColor,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Text(
                                  'continue_text'.tr,
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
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
