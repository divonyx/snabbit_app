import 'package:get/get.dart';
import '../../../../reusability/utils/utils.dart';
import '../../../routes/app_pages.dart';

class BookingCheckoutController extends GetxController {
  String date = 'Today';
  String slot = '12:00 PM';
  String durationLabel = '60 min';
  double servicePrice = 89.0;
  double originalServicePrice = 199.0;
  double expertMobilityFee = 5.0;
  double platformFee = 0.0;
  double govtTax = 4.70;
  double proExpertFee = 10.0;
  double starterPackPrice = 99.0;

  String addressTitle = 'home';
  String addressSubtitle = '1b, xxx';
  String fullAddress = '';

  final isProSelected = false.obs;
  final isStarterPackAdded = false.obs;
  final isPolicyExpanded = true.obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is Map) {
      if (args['date'] != null && args['date'].toString().trim().isNotEmpty) {
        date = args['date'].toString().trim();
      }
      final s = args['slot'] ?? args['time'];
      if (s != null && s.toString().trim().isNotEmpty) {
        slot = s.toString().trim();
      }
      final d = args['durationLabel'] ?? args['duration'];
      if (d != null && d.toString().trim().isNotEmpty) {
        durationLabel = d.toString().trim();
      }
      if (args['servicePrice'] != null) {
        servicePrice = (num.tryParse(args['servicePrice'].toString()) ?? 89.0).toDouble();
      }
      if (args['originalPrice'] != null) {
        originalServicePrice = (num.tryParse(args['originalPrice'].toString()) ?? 199.0).toDouble();
      }
      if (args['starterPackAdded'] == true) {
        isStarterPackAdded.value = true;
      }
      if (args['addressTitle'] != null && args['addressTitle'].toString().trim().isNotEmpty) {
        addressTitle = args['addressTitle'].toString().trim();
      }
      if (args['addressSubtitle'] != null && args['addressSubtitle'].toString().trim().isNotEmpty) {
        addressSubtitle = args['addressSubtitle'].toString().trim();
      }
      if (args['fullAddress'] != null && args['fullAddress'].toString().trim().isNotEmpty) {
        fullAddress = args['fullAddress'].toString().trim();
      }
    }
    if (fullAddress.isEmpty) {
      final lines = Utils().getAddressLines();
      if (addressTitle.isEmpty) addressTitle = lines.title.isEmpty ? 'home' : lines.title;
      if (addressSubtitle.isEmpty) addressSubtitle = lines.subtitle.isEmpty ? '1b, xxx' : lines.subtitle;
      fullAddress = Utils().getAddress();
    }
  }

  double get totalToPay {
    double total = servicePrice + expertMobilityFee + platformFee + govtTax;
    if (isProSelected.value) {
      total += proExpertFee;
    }
    if (isStarterPackAdded.value) {
      total += starterPackPrice;
    }
    return total;
  }

  double get totalSavings {
    double savings = originalServicePrice - servicePrice;
    if (isStarterPackAdded.value) {
      savings += (598.0 - 99.0);
    }
    return savings;
  }

  String get formattedTotalToPay {
    final total = totalToPay;
    if (total == total.truncateToDouble()) {
      return total.toInt().toString();
    }
    return total.toStringAsFixed(1);
  }

  String get formattedSavings {
    return totalSavings.round().toString();
  }

  void togglePro() {
    isProSelected.value = !isProSelected.value;
  }

  void toggleStarterPack() {
    isStarterPackAdded.value = !isStarterPackAdded.value;
  }

  void togglePolicy() {
    isPolicyExpanded.value = !isPolicyExpanded.value;
  }

  void proceedToPay() {
    final bookingPayload = {
      'id': 'BK${DateTime.now().millisecondsSinceEpoch}',
      'service': 'House Help',
      'date': date,
      'time': slot,
      'slot': slot,
      'duration': durationLabel,
      'durationLabel': durationLabel,
      'visits': '1 visit',
      'amount': totalToPay,
      'hasPro': isProSelected.value,
      'hasStarterPack': isStarterPackAdded.value,
      'address': fullAddress,
      'addressTitle': addressTitle,
      'addressSubtitle': addressSubtitle,
      'servicePrice': servicePrice,
      'originalServicePrice': originalServicePrice,
      'expertMobilityFee': expertMobilityFee,
      'platformFee': platformFee,
      'govtTax': govtTax,
      'proExpertFee': isProSelected.value ? proExpertFee : 0.0,
      'starterPackPrice': isStarterPackAdded.value ? starterPackPrice : 0.0,
      'savings': totalSavings,
      'createdAt': DateTime.now().millisecondsSinceEpoch,
    };

    Utils().setBox('active_booking_draft', bookingPayload);

    Get.toNamed(
      Routes.PAYMENT_OPTIONS,
      arguments: {
        'amount': totalToPay,
        'isBooking': true,
        'booking': bookingPayload,
      },
    );
  }
}
