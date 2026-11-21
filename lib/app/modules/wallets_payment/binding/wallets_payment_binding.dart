import 'package:get/get.dart';
import '../controller/wallets_payment_controller.dart';

class WalletsPaymentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<WalletsPaymentController>(() => WalletsPaymentController());
  }
}
