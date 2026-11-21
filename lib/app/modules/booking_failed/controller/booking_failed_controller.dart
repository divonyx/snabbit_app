import 'package:get/get.dart';
import '../../../routes/app_pages.dart';
import '../../dashboard/controller/dashboard_controller.dart';

class BookingFailedController extends GetxController {
  final booking = Rxn<Map<String, dynamic>>();

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is Map) {
      booking.value = Map<String, dynamic>.from(args);
    }
  }

  void onBack() {
    Get.offAllNamed(Routes.DASHBOARD);
    try {
      Get.find<DashboardController>().changeTab(1);
    } catch (_) {}
  }
}
