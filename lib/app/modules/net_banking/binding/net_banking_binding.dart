import 'package:get/get.dart';
import '../controller/net_banking_controller.dart';

class NetBankingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NetBankingController>(() => NetBankingController());
  }
}
