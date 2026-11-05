import 'package:get/get.dart';
import '../../../../reusability/shared/app_snackbar.dart';
import '../../../../reusability/utils/utils.dart';
import '../../dashboard/controller/dashboard_controller.dart';
import '../../home/controller/home_controller.dart';

class ProfileController extends GetxController {
  /// TODO: read from package_info_plus.
  static const appVersion = '1.0.0';

  final name = ''.obs;

  /// TODO: from API.
  final walletBalance = 0.obs;
  final hasActiveOffers = false.obs;

  @override
  void onInit() {
    super.onInit();
    name.value = Utils().getName();
  }

  void onEditProfile() => _soon();

  void onMyBookings() => Get.find<DashboardController>().changeTab(1);

  void onWallet() => _soon();

  void onOffers() => _soon();

  void onHelp() => _soon();

  /// Saved Addresses -> same location screen as the Home header.
  void onSavedAddresses() => Get.find<HomeController>().openLocation();

  void onManageAccount() => _soon();

  void onLogout() => Utils().logOutData();

  void _soon() => AppSnackbar.info('coming_soon'.tr);
}
