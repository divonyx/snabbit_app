import 'package:get/get.dart';
import '../../../data/model/refund_status_model.dart';

class RefundStatusController extends GetxController {
  final isLoading = false.obs;
  final refunds = <RefundItem>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchRefunds();
  }

  /// Fetches refund status from API. Currently defaults to empty list
  /// matching the "No Refunds" design.
  Future<void> fetchRefunds() async {
    isLoading.value = true;
    try {
      // Future API integration:
      // final data = await apiProvider.getUserRefunds();
      // refunds.assignAll(data);
      refunds.clear();
    } finally {
      isLoading.value = false;
    }
  }
}
