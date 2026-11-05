import 'package:get/get.dart';
import '../controller/refer_and_earn_controller.dart';

class ReferAndEarnBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ReferAndEarnController>(() => ReferAndEarnController());
  }
}
