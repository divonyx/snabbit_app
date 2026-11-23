import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../reusability/services/notification_service.dart';
import '../../../../reusability/utils/utils.dart';
import '../../../routes/app_pages.dart';

class SplashController extends GetxController {
  bool _isDisposed = false;

  @override
  void onInit() {
    super.onInit();
    Future.delayed(const Duration(milliseconds: 500), () {
      NotificationService.requestPermissionOnFirstInstall();
    });
    _startTimer();
  }

  void _startTimer() {
    final netCheckFuture = Utils.hasInternet();
    final splashTimerFuture = Future.delayed(const Duration(milliseconds: 2400));

    Future.wait([netCheckFuture, splashTimerFuture]).then((results) {
      if (_isDisposed) return;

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

      final hasNet = results[0] as bool;
      if (!hasNet) {
        // If device has no internet connection, direct to No Internet screen
        Get.offAllNamed(Routes.NO_INTERNET);
        return;
      }

      // If connected:
      // Check if user is already logged in:
      // If logged in & location added -> goes directly to Home (DASHBOARD)
      // If not logged in (or logged out) -> goes to LOGIN
      final next = Utils().nextRoute();
      Get.offAllNamed(next);
    });
  }

  @override
  void onClose() {
    _isDisposed = true;
    super.onClose();
  }
}
