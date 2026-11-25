import 'dart:async';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../reusability/shared/app_snackbar.dart';
import '../../../routes/app_pages.dart';

class ReferAndEarnController extends GetxController {
  static const referralLink =
      'https://snabbit.onelink.me/9VLH/xndqece9?deep_link_value=MzVaMTY1XzI';

  final isCopied = false.obs;
  Timer? _copyTimer;

  String get shareMessage =>
      '''Hey 👋

I've been using Snabbit and it's been such a lifesaver.
I could share it with someone and I thought of you! 🙌

Trained experts are sent in minutes for home cleaning, dishwashing, bathroom cleaning, packing/unpacking, and laundry!

Join the app with my referral link and get ₹50 in your wallet after your 1st booking!
Link: $referralLink

If you've got any questions, just ping me 😊''';

  void onBack() => Get.back();

  void onHistory() {
    Get.toNamed(Routes.GIFT_HISTORY);
  }

  void copyLink() {
    Clipboard.setData(const ClipboardData(text: referralLink));
    _copyTimer?.cancel();
    isCopied.value = true;
    _copyTimer = Timer(const Duration(seconds: 2), () {
      isCopied.value = false;
    });
  }

  Future<void> shareToWhatsApp() async {
    final text = Uri.encodeComponent(shareMessage);
    final waUri = Uri.parse('whatsapp://send?text=$text');
    final webUri = Uri.parse('https://api.whatsapp.com/send?text=$text');
    final shortUri = Uri.parse('https://wa.me/?text=$text');

    try {
      final launched = await launchUrl(
        waUri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched) {
        final webLaunched = await launchUrl(
          webUri,
          mode: LaunchMode.externalApplication,
        );
        if (!webLaunched) {
          final shortLaunched = await launchUrl(
            shortUri,
            mode: LaunchMode.externalApplication,
          );
          if (!shortLaunched) {
            AppSnackbar.error('whatsapp_not_found'.tr);
          }
        }
      }
    } catch (_) {
      try {
        final webLaunched = await launchUrl(
          webUri,
          mode: LaunchMode.externalApplication,
        );
        if (!webLaunched) {
          AppSnackbar.error('whatsapp_not_found'.tr);
        }
      } catch (_) {
        AppSnackbar.error('whatsapp_not_found'.tr);
      }
    }
  }

  @override
  void onClose() {
    _copyTimer?.cancel();
    super.onClose();
  }
}
