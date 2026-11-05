import 'package:get/get.dart';
import '../controller/profile_controller.dart';

/// Only needed if Profile is ever opened as its own route.
class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfileController>(() => ProfileController());
  }
}
