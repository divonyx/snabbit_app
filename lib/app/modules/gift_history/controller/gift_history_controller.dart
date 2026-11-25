import 'package:get/get.dart';
import '../../../../reusability/utils/utils.dart';

class GiftHistoryController extends GetxController {
  final claimedInvites = <Map<String, dynamic>>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadInvites();
  }

  void loadInvites() {
    final raw = Utils().getBox('claimed_invites');
    if (raw is List) {
      claimedInvites.assignAll(
        raw.map((e) => Map<String, dynamic>.from(e as Map)).toList(),
      );
    }
  }

  void onBack() => Get.back();
}
