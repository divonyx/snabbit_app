import 'dart:async';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class RegisterSuccessController extends GetxController {
  Timer? _timer;

  @override
  void onReady() {
    super.onReady();

    _timer = Timer(
      const Duration(milliseconds: 1400),
      () => Get.offAllNamed(Routes.DASHBOARD),
    );
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
