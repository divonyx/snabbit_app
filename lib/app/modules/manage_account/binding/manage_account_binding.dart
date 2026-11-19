import 'package:get/get.dart';
import '../controller/manage_account_controller.dart';

class ManageAccountBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ManageAccountController>(() => ManageAccountController());
  }
}
