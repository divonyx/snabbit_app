import 'package:get/get.dart';
import '../../home/controller/home_controller.dart';
import '../../my_bookings/controller/my_bookings_controller.dart';
import '../../profile/controller/profile_controller.dart';
import '../controller/dashboard_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<DashboardController>(DashboardController());
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<MyBookingsController>(() => MyBookingsController());
    Get.lazyPut<ProfileController>(() => ProfileController());
  }
}
