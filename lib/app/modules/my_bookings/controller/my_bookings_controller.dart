import 'dart:async';
import 'package:get/get.dart';
import '../../../../reusability/utils/service_area.dart';
import '../../../../reusability/utils/utils.dart';
import '../../dashboard/controller/dashboard_controller.dart';
import '../../home/controller/home_controller.dart';

class MyBookingsController extends GetxController {
  final bookings = <Map<String, dynamic>>[].obs;
  final isLoading = false.obs;

  /// Shows "This service isn't available at your address yet" banner
  final showNotAvailableBanner = false.obs;
  Timer? _bannerTimer;

  @override
  void onInit() {
    super.onInit();
    loadBookings();
  }

  void loadBookings() {
    bookings.value = Utils().getBookings();
  }

  bool get isServiceAvailable {
    final addr = Utils().getAddress();
    if (addr.isNotEmpty) {
      return ServiceArea.isServiceable(addr);
    }
    final boxed = Utils().getBox('is_serviceable');
    if (boxed is bool) return boxed;
    if (Get.isRegistered<HomeController>()) {
      return Get.find<HomeController>().isServiceable.value;
    }
    return false;
  }

  void hideBanner() {
    showNotAvailableBanner.value = false;
    _bannerTimer?.cancel();
  }

  /// "Book now":
  /// If service is not available at user address, show the banner.
  /// If available, go to Home tab to book.
  void onBookNow() {
    if (!isServiceAvailable) {
      showNotAvailableBanner.value = true;
      _bannerTimer?.cancel();
      _bannerTimer = Timer(const Duration(seconds: 5), () {
        showNotAvailableBanner.value = false;
      });
      return;
    }

    hideBanner();

    Get.find<DashboardController>().changeTab(0);
    try {
      final homeCtrl = Get.find<HomeController>();
      homeCtrl.loadLocation();
    } catch (_) {}
  }

  @override
  void onClose() {
    _bannerTimer?.cancel();
    super.onClose();
  }
}
