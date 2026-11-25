import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../reusability/utils/utils.dart';
import '../../../routes/app_pages.dart';
import '../../dashboard/controller/dashboard_controller.dart';
import '../../home/controller/home_controller.dart';
import '../../home/view/serviceable_home_view.dart' show showSavedAddressSheet;

class YourExpertsController extends GetxController {
  final addressTitle = ''.obs;
  final addressSubtitle = ''.obs;
  final fullAddress = ''.obs;
  final hasLocation = false.obs;

  HomeController get homeController => Get.isRegistered<HomeController>()
      ? Get.find<HomeController>()
      : Get.put(HomeController());

  @override
  void onInit() {
    super.onInit();
    loadLocation();
    _listenToHomeLocation();
    _checkOpenSavedSheet();
  }

  @override
  void onReady() {
    super.onReady();
    _checkOpenSavedSheet();
  }

  bool _sheetOpened = false;

  void _checkOpenSavedSheet() {
    if (_sheetOpened) return;
    final args = Get.arguments;
    if (args is Map && args['openSavedAddressSheet'] == true) {
      _sheetOpened = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final ctx = Get.context;
        if (ctx != null) onLocationTap(ctx);
      });
    }
  }

  void _listenToHomeLocation() {
    if (Get.isRegistered<HomeController>()) {
      final h = Get.find<HomeController>();
      ever(h.address, (_) => loadLocation());
      ever(h.selectedAddressId, (_) => loadLocation());
      ever(h.addressTitle, (_) => loadLocation());
      ever(h.addressSubtitle, (_) => loadLocation());
    }
  }

  void loadLocation() {
    fullAddress.value = Utils().getAddress();
    final lines = Utils().getAddressLines();
    addressTitle.value = lines.title;
    addressSubtitle.value = lines.subtitle;
    hasLocation.value = fullAddress.value.isNotEmpty;
  }

  String get displayLocation {
    final t = addressTitle.value;
    final s = addressSubtitle.value;
    if (t.isNotEmpty && s.isNotEmpty) {
      return '$t | $s';
    } else if (t.isNotEmpty) {
      return t;
    } else if (s.isNotEmpty) {
      return s;
    } else if (fullAddress.value.isNotEmpty) {
      return fullAddress.value;
    }
    return 'location'.tr;
  }

  void onLocationTap(BuildContext context) {
    final saved = Utils().getSavedAddresses();
    final hasAddr = Utils().getAddress().isNotEmpty;

    if (saved.isNotEmpty || hasAddr) {
      showSavedAddressSheet(homeController, fromYourExperts: true);
    } else {
      Get.toNamed(
        Routes.LOCATION,
        arguments: {'fromYourExperts': true},
      )?.then((_) => loadLocation());
    }
  }

  void onBookNow([BuildContext? context]) {
    if (Get.isRegistered<DashboardController>()) {
      Get.find<DashboardController>().changeTab(0);
      Get.until(
        (route) => route.settings.name == Routes.DASHBOARD || route.isFirst,
      );
    } else {
      Get.offAllNamed(Routes.DASHBOARD);
    }
  }

  void onBack() {
    Get.back();
  }
}
