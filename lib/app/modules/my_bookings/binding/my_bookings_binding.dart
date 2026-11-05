import 'package:get/get.dart';
import '../controller/my_bookings_controller.dart';

/// Only needed if My Bookings is ever opened as its own route.
class MyBookingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MyBookingsController>(() => MyBookingsController());
  }
}
