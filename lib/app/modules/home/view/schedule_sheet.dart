import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../reusability/shared/app_snackbar.dart';
import '../../../../reusability/theme/app_colors.dart';
import '../../../../reusability/theme/app_textstyle.dart';
import 'one_time_offer_sheet.dart';

class DurationOption {
  final String label;
  final int price;
  final int originalPrice;

  const DurationOption(this.label, this.price, this.originalPrice);
}

class SlotOption {
  final String time;
  final bool isSoldOut;
  final int? extraFee;
  final String? tag;

  const SlotOption(
    this.time, {
    this.isSoldOut = false,
    this.extraFee,
    this.tag,
  });
}

void showScheduleSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.white,
    builder: (_) => const ScheduleSheet(),
  );
}

class ScheduleSheet extends StatefulWidget {
  const ScheduleSheet({super.key});

  @override
  State<ScheduleSheet> createState() => _ScheduleSheetState();
}

class _ScheduleSheetState extends State<ScheduleSheet> {
  // Persistent state to remember user selections when navigating back & reopening
  static int? _savedDateIndex;
  static int? _savedDurationIndex;
  static String? _savedPeriod;
  static String? _savedSlot;
  static bool _savedStarterPackAdded = false;

  int? _selectedDateIndex; // 0: Today, 1: Tomorrow, 2: Friday (null initially until selected)
  int? _selectedDurationIndex; // Null initially until selected
  String _selectedPeriod = 'Morning'; // 'Morning', 'Afternoon', 'Evening'
  String? _selectedSlot;
  bool _starterPackAdded = false;

  Timer? _countdownTimer;
  Timer? _bannerTimer;
  String? _topBannerMessage;

  @override
  void initState() {
    super.initState();

    // Restore saved selections if user had selected them previously
    _selectedDateIndex = _savedDateIndex;
    _selectedDurationIndex = _savedDurationIndex;
    _selectedSlot = _savedSlot;
    _starterPackAdded = _savedStarterPackAdded;

    if (_savedPeriod != null) {
      _selectedPeriod = _savedPeriod!;
    } else {
      // Auto-select available period if morning has passed
      if (_isPeriodDisabled('Morning')) {
        _selectedPeriod = 'Afternoon';
      }
      if (_isPeriodDisabled('Afternoon')) {
        _selectedPeriod = 'Evening';
      }
    }

    // If today is selected but the restored period is now disabled, auto switch to available period
    if (_selectedDateIndex == 0 && _isPeriodDisabled(_selectedPeriod)) {
      if (!_isPeriodDisabled('Afternoon')) {
        _selectedPeriod = 'Afternoon';
      } else if (!_isPeriodDisabled('Evening')) {
        _selectedPeriod = 'Evening';
      }
      _selectedSlot = null;
      _savedSlot = null;
      _savedPeriod = _selectedPeriod;
    }

    // Tick every second to smoothly update countdown timers
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    _bannerTimer?.cancel();
    super.dispose();
  }

  bool _isPeriodDisabled(String period) {
    if (_selectedDateIndex != 0) return false; // Tomorrow has all slots available
    final now = DateTime.now();
    if (period == 'Morning') {
      return now.hour >= 12; // Morning passed after 12:00 PM
    } else if (period == 'Afternoon') {
      return now.hour >= 18; // Afternoon passed after 6:00 PM
    } else if (period == 'Evening') {
      return now.hour >= 21; // Evening passed after 9:00 PM
    }
    return false;
  }

  void _showTopBanner(String message) {
    _bannerTimer?.cancel();
    setState(() {
      _topBannerMessage = message;
    });
    _bannerTimer = Timer(const Duration(milliseconds: 2500), () {
      if (mounted) {
        setState(() {
          _topBannerMessage = null;
        });
      }
    });
  }

  String? _getSlotTag(String slotTime) {
    if (_selectedDateIndex != 0) return null; // Only for Today
    final now = DateTime.now();

    if (_selectedPeriod == 'Morning' && slotTime == '11:45 AM') {
      final target1145 = DateTime(now.year, now.month, now.day, 11, 45);
      final diff = target1145.difference(now);
      final totalSeconds = diff.inSeconds;

      // Only starts countdown when 30 minutes or less remain (11:15 AM to 11:45 AM)
      // Disappears automatically once 11:45 AM is reached
      if (totalSeconds > 0 && totalSeconds <= 30 * 60) {
        final mins = (totalSeconds / 60).ceil();
        return 'in $mins min';
      }
      return null;
    } else if (_selectedPeriod == 'Afternoon' && slotTime == '1:00 PM') {
      final target1pm = DateTime(now.year, now.month, now.day, 13, 0);
      final diff = target1pm.difference(now);
      final totalSeconds = diff.inSeconds;

      // Only starts countdown when 30 minutes or less remain (12:30 PM to 1:00 PM)
      // Disappears automatically once 1:00 PM is reached
      if (totalSeconds > 0 && totalSeconds <= 30 * 60) {
        final mins = (totalSeconds / 60).ceil();
        return 'in $mins min';
      }
      return null;
    }
    return null;
  }

  final List<String> _dates = ['Today', 'Tomorrow', 'Friday'];

  final List<DurationOption> _durations = const [
    DurationOption('60 min', 99, 199),
    DurationOption('90 min', 159, 269),
    DurationOption('2 hrs', 209, 399),
    DurationOption('2.5 hrs', 259, 499),
    DurationOption('3 hrs', 309, 599),
    DurationOption('3.5 hrs', 359, 699),
    DurationOption('4 hrs', 409, 799),
  ];

  final List<SlotOption> _todayMorning = const [
    SlotOption('11:00 AM', isSoldOut: true),
    SlotOption('11:15 AM', isSoldOut: true),
    SlotOption('11:30 AM', isSoldOut: true),
    SlotOption('11:45 AM', extraFee: 15),
    SlotOption('12:00 PM', extraFee: 15),
    SlotOption('12:15 PM', extraFee: 15),
    SlotOption('12:30 PM', extraFee: 15),
    SlotOption('12:45 PM', extraFee: 15),
  ];

  final List<SlotOption> _todayAfternoon = const [
    SlotOption('1:00 PM'),
    SlotOption('1:15 PM'),
    SlotOption('1:30 PM'),
    SlotOption('1:45 PM'),
    SlotOption('2:00 PM'),
    SlotOption('2:15 PM'),
    SlotOption('2:30 PM'),
    SlotOption('2:45 PM'),
    SlotOption('3:00 PM'),
    SlotOption('3:15 PM'),
    SlotOption('3:30 PM'),
    SlotOption('3:45 PM'),
    SlotOption('4:00 PM'),
    SlotOption('4:15 PM'),
    SlotOption('4:30 PM'),
    SlotOption('4:45 PM'),
    SlotOption('5:00 PM'),
    SlotOption('5:15 PM'),
    SlotOption('5:30 PM'),
    SlotOption('5:45 PM'),
  ];

  final List<SlotOption> _todayEvening = const [
    SlotOption('6:00 PM'),
    SlotOption('6:15 PM'),
    SlotOption('6:30 PM'),
    SlotOption('6:45 PM'),
    SlotOption('7:00 PM'),
    SlotOption('7:15 PM'),
    SlotOption('7:30 PM'),
    SlotOption('7:45 PM', isSoldOut: true),
    SlotOption('8:00 PM', isSoldOut: true),
    SlotOption('8:15 PM'),
    SlotOption('8:30 PM'),
    SlotOption('8:45 PM'),
  ];

  final List<SlotOption> _tomorrowMorning = const [
    SlotOption('8:00 AM'),
    SlotOption('8:15 AM'),
    SlotOption('8:30 AM'),
    SlotOption('8:45 AM'),
    SlotOption('9:00 AM', extraFee: 15),
    SlotOption('9:15 AM', extraFee: 15),
    SlotOption('9:30 AM', extraFee: 15),
    SlotOption('9:45 AM', extraFee: 15),
    SlotOption('10:00 AM', extraFee: 15),
    SlotOption('10:15 AM', extraFee: 15),
    SlotOption('10:30 AM', extraFee: 15),
    SlotOption('10:45 AM', extraFee: 15),
    SlotOption('11:00 AM', extraFee: 15),
    SlotOption('11:15 AM', extraFee: 15),
    SlotOption('11:30 AM', extraFee: 15),
    SlotOption('11:45 AM', extraFee: 15),
    SlotOption('12:00 PM', extraFee: 15),
    SlotOption('12:15 PM'),
    SlotOption('12:30 PM'),
    SlotOption('12:45 PM'),
  ];

  final List<SlotOption> _tomorrowAfternoon = const [
    SlotOption('12:00 PM', extraFee: 15),
    SlotOption('12:15 PM', extraFee: 15),
    SlotOption('12:30 PM', extraFee: 15),
    SlotOption('12:45 PM'),
    SlotOption('1:00 PM'),
    SlotOption('1:15 PM'),
    SlotOption('1:30 PM'),
    SlotOption('1:45 PM'),
    SlotOption('2:00 PM'),
    SlotOption('2:15 PM'),
    SlotOption('2:30 PM'),
    SlotOption('2:45 PM'),
    SlotOption('3:00 PM'),
    SlotOption('3:15 PM'),
    SlotOption('3:30 PM'),
    SlotOption('3:45 PM'),
    SlotOption('4:00 PM'),
    SlotOption('4:15 PM'),
    SlotOption('4:30 PM'),
    SlotOption('4:45 PM'),
    SlotOption('5:00 PM'),
    SlotOption('5:15 PM'),
    SlotOption('5:30 PM'),
    SlotOption('5:45 PM'),
  ];

  final List<SlotOption> _tomorrowEvening = const [
    SlotOption('5:00 PM'),
    SlotOption('5:15 PM'),
    SlotOption('5:30 PM'),
    SlotOption('5:45 PM'),
    SlotOption('6:00 PM'),
    SlotOption('6:15 PM'),
    SlotOption('6:30 PM'),
    SlotOption('6:45 PM'),
    SlotOption('7:00 PM'),
    SlotOption('7:15 PM'),
    SlotOption('7:30 PM'),
    SlotOption('7:45 PM', isSoldOut: true),
  ];

  List<SlotOption> _getCurrentSlots() {
    if (_selectedDateIndex == 0) {
      if (_selectedPeriod == 'Morning') return _todayMorning;
      if (_selectedPeriod == 'Afternoon') return _todayAfternoon;
      return _todayEvening;
    } else if (_selectedDateIndex == 1) {
      if (_selectedPeriod == 'Morning') return _tomorrowMorning;
      if (_selectedPeriod == 'Afternoon') return _tomorrowAfternoon;
      return _tomorrowEvening;
    }
    return [];
  }

  void _showNotifyModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _NotifyMeModal(),
    );
  }

  void _showStarterPackCelebration() {
    showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (ctx) {
        Future.delayed(const Duration(milliseconds: 1700), () {
          if (ctx.mounted) Navigator.of(ctx).pop();
        });
        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          insetPadding: const EdgeInsets.symmetric(horizontal: 24),
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              const _ConfettiParticles(),
              Container(
                width: 280,
                padding: const EdgeInsets.fromLTRB(20, 26, 20, 24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.12),
                      blurRadius: 18,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      'assets/images/starter_pack_offer.png',
                      height: 85,
                      width: 180,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Starter Pack activated',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 16.5,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF1E1E1E),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDateSelector() {
    return Row(
      children: List.generate(_dates.length, (i) {
        final isSelected = _selectedDateIndex == i;
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              right: i < _dates.length - 1 ? 12 : 0,
            ),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                setState(() {
                  _selectedDateIndex = i;
                  _savedDateIndex = i;
                  _selectedSlot = null;
                  _savedSlot = null;
                  if (i == 2) {
                    _selectedDurationIndex = null;
                    _savedDurationIndex = null;
                  }
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 14),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFFFFF0F6) : Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isSelected ? AppColors.appPrimaryColor : const Color(0xFFE5E7EB),
                    width: isSelected ? 1.5 : 1.0,
                  ),
                ),
                child: Text(
                  _dates[i],
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14.5,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                    color: isSelected ? AppColors.appPrimaryColor : const Color(0xFF1E1E1E),
                  ),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildDurationSelector() {
    return SizedBox(
      height: 82,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _durations.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, i) {
          final item = _durations[i];
          final isSelected = _selectedDurationIndex == i;
          final displayPrice = _starterPackAdded
              ? (item.price - 99).clamp(0, 9999)
              : item.price;

          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedDurationIndex = i;
                _savedDurationIndex = i;
                _selectedSlot = null;
                _savedSlot = null;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 104,
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFFFFF0F6) : Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isSelected ? AppColors.appPrimaryColor : const Color(0xFFE5E7EB),
                  width: isSelected ? 1.5 : 1.0,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    item.label,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14,
                      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                      color: const Color(0xFF222222),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '₹$displayPrice',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF1F1F1F),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '₹${item.originalPrice}',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 11,
                          color: const Color(0xFF9E9E9E),
                          decoration: TextDecoration.lineThrough,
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
    );
  }

  @override
  Widget build(BuildContext context) {
    final isLocked = _selectedDateIndex == 2; // Friday is locked
    final canContinue = !isLocked && _selectedDateIndex != null && _selectedDurationIndex != null && _selectedSlot != null;

    return Material(
      color: Colors.white,
      child: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Column(
          children: [
            // AppBar Header: ← Schedule
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 20, 12),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Padding(
                      padding: EdgeInsets.all(4),
                      child: Icon(
                        Icons.arrow_back_rounded,
                        size: 26,
                        color: Color(0xFF1E1E1E),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Schedule',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF1E1E1E),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1, color: Color(0xFFF0F0F0)),

            // Content: On Friday (isLocked), centers the lock icon + text + button vertically
            Expanded(
              child: isLocked
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Select Date',
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFF1F1F1F),
                                ),
                              ),
                              const SizedBox(height: 12),
                              _buildDateSelector(),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const _FridayLockGraphic(),
                                const SizedBox(height: 16),
                                Text(
                                  'Slots open at 8 PM tonight',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 16.5,
                                    fontWeight: FontWeight.w700,
                                    color: const Color(0xFF1E1E1E),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                GestureDetector(
                                  onTap: _showNotifyModal,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                                    decoration: BoxDecoration(
                                      color: AppColors.appPrimaryColor,
                                      borderRadius: BorderRadius.circular(22),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          'Notify me',
                                          style: GoogleFonts.plusJakartaSans(
                                            fontSize: 14.5,
                                            fontWeight: FontWeight.w700,
                                            color: Colors.white,
                                          ),
                                        ),
                                        const SizedBox(width: 4),
                                        const Icon(
                                          Icons.chevron_right_rounded,
                                          color: Colors.white,
                                          size: 18,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    )
                  : SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Select Date',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF1F1F1F),
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildDateSelector(),
                          if (_selectedDateIndex != null) ...[
                            const SizedBox(height: 24),
                            Text(
                              'Select Duration',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF1F1F1F),
                              ),
                            ),
                            const SizedBox(height: 12),
                            _buildDurationSelector(),
                            if (_selectedDurationIndex != null) ...[
                            const SizedBox(height: 28),
                            // Select Start Time
                            Text(
                              'Select Start Time',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF1F1F1F),
                              ),
                            ),
                            const SizedBox(height: 14),

                            // Period tabs (Morning, Afternoon, Evening) with underline
                            Row(
                              children: ['Morning', 'Afternoon', 'Evening'].map((period) {
                                final isDisabled = _isPeriodDisabled(period);
                                final isSelected = !isDisabled && _selectedPeriod == period;

                                return GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: () {
                                    if (isDisabled) {
                                      _showTopBanner('No $period slots available');
                                      return;
                                    }
                                    setState(() {
                                      _selectedPeriod = period;
                                      _savedPeriod = period;
                                      _selectedSlot = null;
                                      _savedSlot = null;
                                    });
                                  },
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 28),
                                    padding: const EdgeInsets.only(bottom: 6),
                                    decoration: BoxDecoration(
                                      border: Border(
                                        bottom: BorderSide(
                                          color: isSelected ? AppColors.appPrimaryColor : Colors.transparent,
                                          width: 2.5,
                                        ),
                                      ),
                                    ),
                                    child: Text(
                                      period,
                                      style: GoogleFonts.plusJakartaSans(
                                        fontSize: 15,
                                        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                                        color: isDisabled
                                            ? const Color(0xFFD1D5DB)
                                            : isSelected
                                                ? AppColors.appPrimaryColor
                                                : const Color(0xFF4B5563),
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                            const SizedBox(height: 22),

                            // Time Slot Grid (4 Columns)
                            Builder(
                              builder: (context) {
                                final slots = _getCurrentSlots();
                                return GridView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: slots.length,
                                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 4,
                                    mainAxisSpacing: 16,
                                    crossAxisSpacing: 8,
                                    childAspectRatio: 1.35,
                                  ),
                                  itemBuilder: (context, i) {
                                    final slot = slots[i];
                                    final isSelected = _selectedSlot == slot.time;
                                    final isSoldOut = slot.isSoldOut;

                                    // Dynamic countdown tag for next upcoming slot
                                    final dynamicTag = _getSlotTag(slot.time) ?? slot.tag;

                                    return GestureDetector(
                                      onTap: isSoldOut
                                          ? null
                                          : () {
                                              setState(() {
                                                _selectedSlot = slot.time;
                                                _savedSlot = slot.time;
                                              });
                                            },
                                      child: Stack(
                                        clipBehavior: Clip.none,
                                        children: [
                                          AnimatedContainer(
                                            duration: const Duration(milliseconds: 180),
                                            decoration: BoxDecoration(
                                              color: isSoldOut
                                                  ? const Color(0xFFF9FAFB)
                                                  : isSelected
                                                      ? const Color(0xFFFFF0F6)
                                                      : Colors.white,
                                              borderRadius: BorderRadius.circular(12),
                                              border: Border.all(
                                                color: isSoldOut
                                                    ? const Color(0xFFE5E7EB)
                                                    : isSelected
                                                        ? AppColors.appPrimaryColor
                                                        : const Color(0xFFE5E7EB),
                                                width: isSelected ? 1.5 : 1.0,
                                              ),
                                            ),
                                            alignment: Alignment.center,
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  slot.time,
                                                  style: GoogleFonts.plusJakartaSans(
                                                    fontSize: 12,
                                                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                                                    color: isSoldOut
                                                        ? const Color(0xFF9CA3AF)
                                                        : const Color(0xFF1F1F1F),
                                                  ),
                                                ),
                                                if (isSoldOut) ...[
                                                  const SizedBox(height: 2),
                                                  Text(
                                                    'Sold Out',
                                                    style: GoogleFonts.plusJakartaSans(
                                                      fontSize: 10,
                                                      fontWeight: FontWeight.w500,
                                                      color: const Color(0xFF9CA3AF),
                                                    ),
                                                  ),
                                                ] else if (slot.extraFee != null) ...[
                                                  const SizedBox(height: 2),
                                                  Text(
                                                    'Extra ₹${slot.extraFee}',
                                                    style: GoogleFonts.plusJakartaSans(
                                                      fontSize: 10,
                                                      fontWeight: FontWeight.w600,
                                                      color: const Color(0xFFD96B00),
                                                    ),
                                                  ),
                                                ],
                                              ],
                                            ),
                                          ),
                                          if (dynamicTag != null)
                                            Positioned(
                                              top: -16, // Clean spacing above the top border of the card
                                              left: 0,
                                              right: 0,
                                              child: Center(
                                                child: Text(
                                                  dynamicTag,
                                                  style: GoogleFonts.plusJakartaSans(
                                                    fontSize: 9.5,
                                                    fontWeight: FontWeight.w600,
                                                    color: AppColors.appPrimaryColor,
                                                  ),
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                          ],
                        ],
                      ],
                    ),
                  ),
                ),

            // Bottom Fixed Bar
            Container(
              padding: EdgeInsets.fromLTRB(20, 12, 20, MediaQuery.of(context).padding.bottom + 12),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Color(0xFFF0F0F0))),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x0A000000),
                    blurRadius: 10,
                    offset: Offset(0, -4),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Starter Pack Banner: ONLY visible when NOT locked (hidden on Friday)
                  if (!isLocked) ...[
                    Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF0F6),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: const Color(0xFFFFD1E3)),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                          decoration: BoxDecoration(
                            color: AppColors.appPrimaryColor,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            'STARTER\nPACK',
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
                          child: _starterPackAdded
                              ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text.rich(
                                      TextSpan(
                                        children: [
                                          TextSpan(
                                            text: 'Saving ₹239 ',
                                            style: GoogleFonts.plusJakartaSans(
                                              fontSize: 13.5,
                                              fontWeight: FontWeight.w700,
                                              color: const Color(0xFF1E1E1E),
                                            ),
                                          ),
                                          TextSpan(
                                            text: 'with Starter Pack',
                                            style: GoogleFonts.plusJakartaSans(
                                              fontSize: 13.5,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.appPrimaryColor,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      'Redeeming 1 of 2 visits',
                                      style: GoogleFonts.plusJakartaSans(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: const Color(0xFF6B7280),
                                      ),
                                    ),
                                  ],
                                )
                              : GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: () => showOneTimeOfferSheet(context),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '2 visits for just ₹99',
                                        style: GoogleFonts.plusJakartaSans(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                          color: const Color(0xFF1E1E1E),
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        '2 x 60 mins visit • ₹50/visit',
                                        style: GoogleFonts.plusJakartaSans(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          color: const Color(0xFF6B7280),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                        ),
                        const SizedBox(width: 8),
                        _starterPackAdded
                            ? GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _starterPackAdded = false;
                                    _savedStarterPackAdded = false;
                                  });
                                  AppSnackbar.info('Starter pack removed');
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(color: const Color(0xFFE0E0E0)),
                                  ),
                                  child: Text(
                                    'Remove',
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: const Color(0xFF1E1E1E),
                                    ),
                                  ),
                                ),
                              )
                            : GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _starterPackAdded = true;
                                    _savedStarterPackAdded = true;
                                  });
                                  _showStarterPackCelebration();
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF1E1E1E),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    'Add',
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
                  const SizedBox(height: 12),
                ],

                // Continue Button
                  GestureDetector(
                    onTap: canContinue
                        ? () {
                            Navigator.pop(context);
                            AppSnackbar.success(
                              'Scheduled for ${_dates[_selectedDateIndex!]} at $_selectedSlot',
                            );
                          }
                        : null,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      height: 52,
                      width: double.infinity,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: canContinue
                            ? AppColors.appPrimaryColor
                            : const Color(0xFFFFB8D2),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        'Continue',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        // Top Notification Banner matching Image 2
        if (_topBannerMessage != null)
          Positioned(
            top: 10,
            left: 20,
            right: 20,
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 220),
              builder: (context, value, child) {
                return Transform.translate(
                  offset: Offset(0, -8 * (1 - value)),
                  child: Opacity(
                    opacity: value,
                    child: child,
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFEBD8), // Soft warm peach matching Image 2
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: Text(
                  _topBannerMessage!,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF262626),
                  ),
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
// Friday Soft Silver-Grey Padlock Graphic (Matches video at 00:17)
// ---------------------------------------------------------------------------
class _FridayLockGraphic extends StatelessWidget {
  const _FridayLockGraphic();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(76, 88),
      painter: _FridayLockPainter(),
    );
  }
}

class _FridayLockPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Soft light silver-grey matching uploaded padlock image
    const lockColor = Color(0xFFA1A4AC);

    // Shackle path: solid filled U arch with uniform 10px thickness
    final shacklePath = Path();
    shacklePath.moveTo(18, 38);
    shacklePath.lineTo(18, 26);
    shacklePath.arcTo(
      Rect.fromLTWH(18, 6, 40, 40),
      math.pi,
      math.pi,
      false,
    );
    shacklePath.lineTo(58, 38);
    shacklePath.lineTo(48, 38);
    shacklePath.lineTo(48, 26);
    shacklePath.arcTo(
      Rect.fromLTWH(28, 16, 20, 20),
      0,
      -math.pi,
      false,
    );
    shacklePath.lineTo(28, 38);
    shacklePath.close();

    // Body path: rounded rectangle with radius 16
    final bodyPath = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(5, 30, 66, 50),
          const Radius.circular(16),
        ),
      );

    // Combine shackle and body into ONE seamless unified solid shape
    final lockPath = Path.combine(PathOperation.union, shacklePath, bodyPath);

    final lockPaint = Paint()
      ..color = lockColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawPath(lockPath, lockPaint);

    // Keyhole cutout: vertical white slit/capsule in center of body
    final keyholePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final keyholeRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: const Offset(38, 55),
        width: 6.5,
        height: 19.0,
      ),
      const Radius.circular(3.25),
    );
    canvas.drawRRect(keyholeRect, keyholePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ---------------------------------------------------------------------------
// Confetti Animation for Starter Pack Celebration
// ---------------------------------------------------------------------------
class _ConfettiParticles extends StatelessWidget {
  const _ConfettiParticles();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 320,
      height: 280,
      child: CustomPaint(
        painter: _ConfettiPainter(),
      ),
    );
  }
}

class _ConfettiPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final colors = [
      const Color(0xFFFF1778),
      const Color(0xFFFF63A5),
      const Color(0xFFFFC83D),
      const Color(0xFF4ADE80),
      const Color(0xFF60A5FA),
      const Color(0xFFA78BFA),
    ];
    final paint = Paint()..style = PaintingStyle.fill;

    final pieces = [
      [20.0, 30.0, 8.0, 14.0, 0.4, 0],
      [45.0, 60.0, 10.0, 6.0, -0.3, 1],
      [15.0, 110.0, 6.0, 12.0, 0.8, 2],
      [35.0, 180.0, 12.0, 7.0, -0.5, 0],
      [20.0, 230.0, 8.0, 14.0, 0.2, 3],
      [50.0, 260.0, 10.0, 6.0, -0.7, 4],
      [300.0, 40.0, 9.0, 12.0, -0.6, 1],
      [280.0, 80.0, 12.0, 6.0, 0.5, 0],
      [310.0, 140.0, 7.0, 14.0, -0.2, 2],
      [285.0, 190.0, 11.0, 8.0, 0.7, 5],
      [305.0, 240.0, 8.0, 13.0, -0.4, 0],
      [270.0, 260.0, 10.0, 6.0, 0.3, 3],
      [90.0, 15.0, 7.0, 13.0, 0.3, 0],
      [160.0, 18.0, 12.0, 6.0, -0.4, 1],
      [230.0, 15.0, 8.0, 12.0, 0.6, 2],
      [110.0, 265.0, 10.0, 7.0, -0.3, 4],
      [210.0, 265.0, 8.0, 13.0, 0.5, 0],
    ];

    for (final p in pieces) {
      paint.color = colors[(p[5] as num).toInt() % colors.length];
      canvas.save();
      canvas.translate(p[0] as double, p[1] as double);
      canvas.rotate(p[4] as double);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset.zero, width: p[2] as double, height: p[3] as double),
          const Radius.circular(2),
        ),
        paint,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ---------------------------------------------------------------------------
// Notify Me Modal for Locked Slots
// ---------------------------------------------------------------------------
class _NotifyMeModal extends StatefulWidget {
  const _NotifyMeModal();

  @override
  State<_NotifyMeModal> createState() => _NotifyMeModalState();
}

class _NotifyMeModalState extends State<_NotifyMeModal> {
  int _selectedDate = 2; // Friday pre-selected
  String _selectedPeriod = 'Morning';
  String? _selectedTime;

  final List<String> _dates = ['Today', 'Tomorrow', 'Friday'];
  final List<String> _times = [
    '6:00 AM', '7:00 AM', '8:00 AM',
    '9:00 AM', '10:00 AM', '11:00 AM',
    '12:00 PM', '1:00 PM', '2:00 PM',
    '3:00 PM', '4:00 PM', '5:00 PM',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.75),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 16, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Select slot time to get notified',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF1E1E1E),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.close_rounded, size: 24, color: Color(0xFF555555)),
                  ),
                ],
              ),
            ),
            const Divider(height: 1, color: Color(0xFFEDEDED)),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Select Date',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF222222),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF9FAFB),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: List.generate(_dates.length, (i) {
                          final isSelected = _selectedDate == i;
                          return Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => _selectedDate = i),
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 10),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: isSelected ? Colors.white : Colors.transparent,
                                  borderRadius: BorderRadius.circular(10),
                                  border: isSelected
                                      ? Border.all(color: AppColors.appPrimaryColor, width: 1.4)
                                      : null,
                                ),
                                child: Text(
                                  _dates[i],
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 13,
                                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                                    color: isSelected ? const Color(0xFF1E1E1E) : const Color(0xFF555555),
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Select Start Time',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF222222),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: ['Morning', 'Afternoon', 'Evening'].map((p) {
                        final isSelected = _selectedPeriod == p;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedPeriod = p),
                          child: Container(
                            margin: const EdgeInsets.only(right: 20),
                            padding: const EdgeInsets.only(bottom: 4),
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  color: isSelected ? AppColors.appPrimaryColor : Colors.transparent,
                                  width: 2.5,
                                ),
                              ),
                            ),
                            child: Text(
                              p,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 13,
                                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                                color: isSelected ? AppColors.appPrimaryColor : const Color(0xFF6B7280),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _times.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: 2.2,
                      ),
                      itemBuilder: (context, i) {
                        final t = _times[i];
                        final isSelected = _selectedTime == t;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedTime = t),
                          child: Container(
                            decoration: BoxDecoration(
                              color: isSelected ? const Color(0xFFFFF0F6) : Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: isSelected ? AppColors.appPrimaryColor : const Color(0xFFE5E7EB),
                                width: isSelected ? 1.5 : 1,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              t,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 13,
                                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                                color: isSelected ? AppColors.appPrimaryColor : const Color(0xFF222222),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: GestureDetector(
                onTap: _selectedTime == null
                    ? null
                    : () {
                        Navigator.pop(context);
                        AppSnackbar.success('You will be notified when slots open!');
                      },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  height: 50,
                  width: double.infinity,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: _selectedTime == null
                        ? const Color(0xFFE5E7EB)
                        : AppColors.appPrimaryColor,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    'Notify me',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: _selectedTime == null ? const Color(0xFF9CA3AF) : Colors.white,
                    ),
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
