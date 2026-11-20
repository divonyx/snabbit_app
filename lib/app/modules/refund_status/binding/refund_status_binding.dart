import 'package:get/get.dart';
import '../controller/refund_status_controller.dart';

class RefundStatusBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RefundStatusController>(() => RefundStatusController());
  }
}
