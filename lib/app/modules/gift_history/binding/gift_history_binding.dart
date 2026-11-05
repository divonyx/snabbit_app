import 'package:get/get.dart';
import '../controller/gift_history_controller.dart';

class GiftHistoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<GiftHistoryController>(() => GiftHistoryController());
  }
}
