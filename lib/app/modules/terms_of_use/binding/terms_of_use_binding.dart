import 'package:get/get.dart';
import '../controller/terms_of_use_controller.dart';

class TermsOfUseBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TermsOfUseController>(() => TermsOfUseController());
  }
}
