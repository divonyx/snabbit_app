import 'package:get/get.dart';
import '../../../../reusability/utils/utils.dart';
import '../../../routes/app_pages.dart';

class LogoutController extends GetxController {
  /// Confirms logout: clears user session and navigates to Splash, which then redirects to Login.
  void onConfirmLogout() {
    // Dismiss bottom sheet first
    Get.back();

    // Clear local stored user keys so fresh login starts clean
    const keys = [
      'is_login',
      'token',
      'user_id',
      'name',
      'gender',
      'phone_no',
      'country_code',
      'address',
      'latitude',
      'longitude',
      'saved_addresses',
      'selected_address_id',
      'flat_no',
      'building_name',
      'address_label',
      'home_details',
      'home_details_done',
      'is_serviceable',
    ];
    for (final k in keys) {
      Utils().removeBox(k);
    }
    Utils().setLogin(false);

    // Navigate to Splash screen -> Splash plays animation -> then navigates to Login
    Get.offAllNamed(Routes.SPLASH);
  }

  /// Cancels logout and closes the bottom sheet.
  void onCancel() {
    Get.back();
  }
}
