import 'package:get/get.dart';
import '../../../../reusability/utils/utils.dart';
import '../../../routes/app_pages.dart';
import '../../profile/controller/profile_controller.dart';

class WalletController extends GetxController {
  final balance = 0.obs;
  final cash = 0.obs;
  final bonus = 0.obs;
  final transactions = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadWallet();
  }

  void loadWallet() {
    cash.value = Utils().getWalletCash();
    bonus.value = Utils().getWalletBonus();
    balance.value = Utils().getWalletBalance();
    transactions.assignAll(Utils().getWalletTransactions());
  }

  Future<void> onAddMoney() async {
    await Get.toNamed(Routes.ADD_MONEY);
    loadWallet();
    if (Get.isRegistered<ProfileController>()) {
      Get.find<ProfileController>().loadProfile();
    }
  }
}
