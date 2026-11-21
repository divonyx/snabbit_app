import 'package:get/get.dart';
import '../controller/booking_failed_controller.dart';

class BookingFailedBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BookingFailedController>(() => BookingFailedController());
  }
}
