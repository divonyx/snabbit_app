import 'package:get/get.dart';

class DashboardController extends GetxController {
  /// 0 = Home, 1 = My Bookings, 2 = Profile
  final currentIndex = 0.obs;

  void changeTab(int index) {
    if (index == currentIndex.value) return;
    currentIndex.value = index;
  }
}
