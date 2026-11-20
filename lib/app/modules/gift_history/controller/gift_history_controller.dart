import 'package:get/get.dart';

class GiftHistoryController extends GetxController {
  /// TODO: load from API.
  final claimedInvites = <Map<String, dynamic>>[].obs;
  final isLoading = false.obs;

  void onBack() => Get.back();
}
