import 'package:get/get.dart';
import '../../../../reusability/utils/utils.dart';

class WalletController extends GetxController {
  final balance = 0.obs;

  @override
  void onInit() {
    super.onInit();
    final savedWallet = Utils().getBox('wallet_balance');
    if (savedWallet != null) {
      balance.value = int.tryParse(savedWallet.toString()) ?? 0;
    }
  }
}
