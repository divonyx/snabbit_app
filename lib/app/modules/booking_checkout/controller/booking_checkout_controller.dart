import 'package:get/get.dart';
import '../../../../reusability/utils/utils.dart';
import '../../../routes/app_pages.dart';

class BookingCheckoutController extends GetxController {
  String date = 'Today';
  String slot = '7:45 PM';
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
      if (args['date'] != null) date = args['date'].toString();
      if (args['slot'] != null) slot = args['slot'].toString();
      if (args['durationLabel'] != null) {
        durationLabel = args['durationLabel'].toString();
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
      if (args['addressTitle'] != null) {
        addressTitle = args['addressTitle'].toString();
      }
      if (args['addressSubtitle'] != null) {
        addressSubtitle = args['addressSubtitle'].toString();
      }
      if (args['fullAddress'] != null) {
        fullAddress = args['fullAddress'].toString();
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
      'duration': durationLabel,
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
