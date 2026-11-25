import 'package:get/get.dart';
import '../controller/your_experts_controller.dart';

class YourExpertsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<YourExpertsController>(() => YourExpertsController());
  }
}
