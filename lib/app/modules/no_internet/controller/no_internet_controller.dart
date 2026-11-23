import 'dart:async';
import 'package:get/get.dart';
import '../../../../reusability/shared/app_snackbar.dart';
import '../../../../reusability/utils/utils.dart';

class NoInternetController extends GetxController {
  final isLoading = false.obs;

  Future<void> tryAgain() async {
    if (isLoading.value) return;
    isLoading.value = true;

    try {
      // Check connectivity with a slight delay for visual feedback on loader
      final results = await Future.wait([
        Utils.hasInternet(),
        Future.delayed(const Duration(milliseconds: 650)),
      ]);

      final hasNet = results[0] as bool;

      if (hasNet) {
        isLoading.value = false;
        // User has reconnected -> proceed to the next route (login / home)
        final next = Utils().nextRoute();
        Get.offAllNamed(next);
      } else {
        isLoading.value = false;
        AppSnackbar.error(
          'Please check your internet connection and try again.',
          title: 'No Connection',
        );
      }
    } catch (_) {
      isLoading.value = false;
      AppSnackbar.error(
        'Please check your internet connection and try again.',
        title: 'No Connection',
      );
    }
  }
}
