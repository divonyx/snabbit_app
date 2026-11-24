import 'package:get/get.dart';
import '../../../../reusability/utils/utils.dart';
import '../../../routes/app_pages.dart';
import '../../dashboard/controller/dashboard_controller.dart';

class BookingFailedController extends GetxController {
  final booking = Rxn<Map<String, dynamic>>();

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is Map) {
      if (args['booking'] is Map) {
        booking.value = Map<String, dynamic>.from(args['booking']);
      } else {
        booking.value = Map<String, dynamic>.from(args);
      }
    }

    // Fallback: If arguments was null or didn't contain complete booking info,
    // read from the active draft stored in GetStorage or the latest booking entry
    final current = booking.value;
    final hasValidTime = current != null &&
        ((current['time'] != null && current['time'].toString().trim().isNotEmpty) ||
         (current['slot'] != null && current['slot'].toString().trim().isNotEmpty));

    if (!hasValidTime) {
      final draft = Utils().getBox('active_booking_draft');
      if (draft is Map) {
        booking.value = Map<String, dynamic>.from(draft);
      } else {
        final allBookings = Utils().getBookings();
        if (allBookings.isNotEmpty) {
          booking.value = Map<String, dynamic>.from(allBookings.first);
        }
      }
    }
  }

  void onBack() {
    if (Get.previousRoute == Routes.HELP_AND_SUPPORT) {
      Get.back();
      return;
    }
    Get.offAllNamed(Routes.DASHBOARD);
    try {
      Get.find<DashboardController>().changeTab(1);
    } catch (_) {}
  }
}
