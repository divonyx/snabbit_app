import 'dart:async';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class RegisterSuccessController extends GetxController {
  Timer? _timer;

  @override
  void onReady() {
    super.onReady();
    // Show "You're registered!" for a moment, then go to Home screen (Dashboard).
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
