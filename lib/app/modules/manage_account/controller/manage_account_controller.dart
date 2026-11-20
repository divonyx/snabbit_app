import 'package:get/get.dart';
import '../../../../reusability/utils/utils.dart';
import '../../logout/view/logout_bottom_sheet.dart';
import '../../manage_data/view/manage_data_bottom_sheet.dart';

class ManageAccountController extends GetxController {
  final name = ''.obs;
  final phoneNo = ''.obs;

  @override
  void onInit() {
    super.onInit();
    name.value = Utils().getName();
    phoneNo.value = Utils().getPhoneNo();
  }

  void onLogout() => LogoutBottomSheet.show();

  void onManageData() => ManageDataBottomSheet.show();
}

