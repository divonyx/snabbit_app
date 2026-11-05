import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../reusability/utils/utils.dart';

enum OtpStatus { idle, verifying, verified, error }

class OtpController extends GetxController {
  static const int otpLength = 4;
  static const int resendSeconds = 15;

  /// Hidden text field that actually receives keyboard input
  final otpTextController = TextEditingController();
  final focusNode = FocusNode();

  final dialCode = '+91'.obs;
  final phone = ''.obs;
  final otp = ''.obs;
  final secondsLeft = resendSeconds.obs;
  final status = OtpStatus.idle.obs;

  Timer? _timer;

  /// "77889 91122"
  String get formattedPhone {
    final p = phone.value;
    if (p.length != 10) return p;
    return '${p.substring(0, 5)} ${p.substring(5)}';
  }

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is Map) {
      dialCode.value = (args['dialCode'] as String?) ?? '+91';
      phone.value = (args['phone'] as String?) ?? '';
    } else if (args is String) {
      phone.value = args;
    }
    _startTimer();
  }

  @override
  void onReady() {
    super.onReady();
    focusNode.requestFocus();
  }

  void onOtpChanged(String value) {
    otp.value = value;
    if (status.value == OtpStatus.error) status.value = OtpStatus.idle;
    if (value.length == otpLength) _verify();
  }

  Future<void> _verify() async {
    focusNode.unfocus();
    status.value = OtpStatus.verifying;

    // TODO: replace with real verify-OTP API call.
    await Future.delayed(const Duration(milliseconds: 600));
    final success = otp.value.length == otpLength;

    if (success) {
      status.value = OtpStatus.verified;
      _timer?.cancel();

      // Save session
      final utils = Utils();
      utils.setLogin(true);
      utils.setBox('country_code', dialCode.value);
      utils.setBox('phone_no', phone.value);

      await Future.delayed(const Duration(milliseconds: 900));

      // New user  -> REGISTER (name + gender) -> SUCCESS -> LOCATION -> HOME
      // Existing  -> straight to the first incomplete step (or HOME)
      Get.offAllNamed(utils.nextRoute());
    } else {
      status.value = OtpStatus.error;
      otpTextController.clear();
      otp.value = '';
      focusNode.requestFocus();
    }
  }

  void resendOtp() {
    if (secondsLeft.value > 0) return;
    // TODO: call resend-OTP API here.
    otpTextController.clear();
    otp.value = '';
    status.value = OtpStatus.idle;
    _startTimer();
    focusNode.requestFocus();
  }

  void editNumber() => Get.back();

  void focusInput() => focusNode.requestFocus();

  void _startTimer() {
    _timer?.cancel();
    secondsLeft.value = resendSeconds;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (secondsLeft.value > 0) {
        secondsLeft.value--;
      } else {
        t.cancel();
      }
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    otpTextController.dispose();
    focusNode.dispose();
    super.onClose();
  }
}
