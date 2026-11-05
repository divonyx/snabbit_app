import 'package:get/get.dart';
import '../controller/address_details_controller.dart';

class AddressDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddressDetailsController>(() => AddressDetailsController());
  }
}
