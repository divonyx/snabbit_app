import 'package:get/get.dart';

class GiftHistoryController extends GetxController {
  /// Claimed invites. Empty -> "No invite claimed" state.
  /// TODO: load from API.
  final claimedInvites = <Map<String, dynamic>>[].obs;
  final isLoading = false.obs;

  void onBack() => Get.back();
}
