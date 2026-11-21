import 'package:get/get.dart';
import '../../home/controller/home_controller.dart';
import '../../my_bookings/controller/my_bookings_controller.dart';

class DashboardController extends GetxController {
  final currentIndex = 0.obs;

  void changeTab(int index) {
    currentIndex.value = index;
    if (index == 0 && Get.isRegistered<HomeController>()) {
      Get.find<HomeController>().loadLocation();
    } else if (index == 1 && Get.isRegistered<MyBookingsController>()) {
      Get.find<MyBookingsController>().loadBookings();
    }
  }
}
