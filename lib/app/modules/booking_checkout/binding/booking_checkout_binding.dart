import 'package:get/get.dart';
import '../controller/booking_checkout_controller.dart';

class BookingCheckoutBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BookingCheckoutController>(() => BookingCheckoutController());
  }
}
