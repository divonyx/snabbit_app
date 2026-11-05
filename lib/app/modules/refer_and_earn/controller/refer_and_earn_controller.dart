import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../reusability/shared/app_snackbar.dart';
import '../../../../reusability/utils/utils.dart';
import '../../../routes/app_pages.dart';

class ReferAndEarnController extends GetxController {
  /// TODO: referral link should come from the API (deep_link_value is per user).
  static const referralLink =
      'https://snabbit.onelink.me/9VLH/xndqece9?deep_link_value=MzVaMTY1XzI';

  final searchController = TextEditingController();

  final isLoadingContacts = false.obs;
  final permissionDenied = false.obs;
  final _all = <Contact>[].obs;
  final query = ''.obs;

  List<Contact> get contacts {
    final q = query.value.trim().toLowerCase();
    if (q.isEmpty) return _all;
    return _all.where((c) {
      final phone = c.phones.isEmpty ? '' : c.phones.first.number;
      return c.displayName.toLowerCase().contains(q) || phone.contains(q);
    }).toList();
  }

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

  void onSearch(String v) => query.value = v;

  /// Asks for contacts permission (system dialog) and loads the device contacts.
  Future<void> loadContacts() async {
    if (isLoadingContacts.value) return;
    isLoadingContacts.value = true;
    try {
      final granted = await FlutterContacts.requestPermission(readonly: true);
      permissionDenied.value = !granted;
      if (!granted) {
        _all.clear();
        return;
      }
      final list = await FlutterContacts.getContacts(withProperties: true);
      _all.assignAll(list.where((c) => c.phones.isNotEmpty).toList());
    } catch (_) {
      permissionDenied.value = true;
    } finally {
      isLoadingContacts.value = false;
    }
  }

  void resetSearch() {
    searchController.clear();
    query.value = '';
  }

  /// Opens WhatsApp chat of the contact with the referral message prefilled.
  Future<void> sendViaWhatsApp(Contact contact) async {
    if (contact.phones.isEmpty) return;
    var digits = contact.phones.first.number.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.startsWith('0')) digits = digits.substring(1);
    if (digits.length == 10) {
      final cc = Utils().getCountryCode().replaceAll(RegExp(r'[^0-9]'), '');
      digits = '${cc.isEmpty ? '91' : cc}$digits';
    }
    final uri = Uri.parse(
      'https://wa.me/$digits?text=${Uri.encodeComponent(shareMessage)}',
    );
    try {
      final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!ok) AppSnackbar.error('whatsapp_not_found'.tr);
    } catch (_) {
      AppSnackbar.error('whatsapp_not_found'.tr);
    }
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
