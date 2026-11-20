import 'package:get/get.dart';
import '../controller/manage_data_controller.dart';

class ManageDataBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ManageDataController>(() => ManageDataController());
  }
}
