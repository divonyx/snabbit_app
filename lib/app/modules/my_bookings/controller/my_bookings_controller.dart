import 'package:get/get.dart';
import '../../dashboard/controller/dashboard_controller.dart';

class MyBookingsController extends GetxController {
  /// TODO: load bookings from API.
  final bookings = <Map<String, dynamic>>[].obs;
  final isLoading = false.obs;

  /// "Book now" -> go to the Home tab.
  void onBookNow() => Get.find<DashboardController>().changeTab(0);
}
