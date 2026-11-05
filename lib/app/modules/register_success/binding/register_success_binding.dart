import 'package:get/get.dart';
import '../controller/register_success_controller.dart';

class RegisterSuccessBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<RegisterSuccessController>(RegisterSuccessController());
  }
}
