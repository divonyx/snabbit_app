import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../reusability/utils/utils.dart';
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
      // Restore system navigation bar to white before navigating
      SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.dark,
          systemNavigationBarColor: Colors.white,
          systemNavigationBarIconBrightness: Brightness.dark,
          systemNavigationBarDividerColor: Colors.transparent,
        ),
      );

      // Check if user is already logged in:
      // If logged in & location added -> goes directly to Home (DASHBOARD)
      // If not logged in (or logged out) -> goes to LOGIN
      final next = Utils().nextRoute();
      Get.offAllNamed(next);
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
