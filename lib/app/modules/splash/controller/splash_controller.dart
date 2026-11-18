import 'dart:async';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class SplashController extends GetxController {
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer(const Duration(milliseconds: 2400), () {
      Get.offNamed(Routes.LOGIN);
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
