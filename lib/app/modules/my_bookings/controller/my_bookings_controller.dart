import 'package:get/get.dart';
import '../../dashboard/controller/dashboard_controller.dart';
import '../../home/controller/home_controller.dart';

class MyBookingsController extends GetxController {
  /// TODO: load bookings from API.
  final bookings = <Map<String, dynamic>>[].obs;
  final isLoading = false.obs;

  /// "Book now" -> go to the Home tab and display serviceable home.
  void onBookNow() {
    Get.find<DashboardController>().changeTab(0);
    try {
      final homeCtrl = Get.find<HomeController>();
      homeCtrl.showServiceable.value = true;
    } catch (_) {}
  }
}
