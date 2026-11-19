import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../reusability/utils/service_area.dart';
import '../../../../reusability/utils/utils.dart';
import '../../../routes/app_pages.dart';

/// "Complete Details": flat / building / save as. Opened after Confirm Location.
class AddressDetailsController extends GetxController {
  final flatController = TextEditingController();
  final buildingController = TextEditingController();
  final labelController = TextEditingController();

  final flat = ''.obs;
  final building = ''.obs;
  final label = ''.obs;

  /// 'home' | 'friends' | 'other'
  final saveAs = 'home'.obs;

  String address = '';
  double lat = 0;
  double lng = 0;
  bool fromHome = false;
  bool addAddress = false;
  String city = '';

  bool get canConfirm {
    if (flat.value.trim().isEmpty || building.value.trim().isEmpty) {
      return false;
    }
    if (saveAs.value == 'other' && label.value.trim().isEmpty) return false;
    return true;
  }

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is Map) {
      address = (args['address'] ?? '').toString();
      lat = (args['lat'] as num?)?.toDouble() ?? 0;
      lng = (args['lng'] as num?)?.toDouble() ?? 0;
      fromHome = args['fromHome'] == true;
      addAddress = args['addAddress'] == true;
    }
    city = ServiceArea.cityOf(address);
  }

  void onBack() => Get.back();

  /// Pencil on the Area field: go back to the map to move the pin.
  void onEditArea() => Get.back();

  void selectSaveAs(String type) => saveAs.value = type;

  void onConfirm() {
    if (!canConfirm) return;
    FocusManager.instance.primaryFocus?.unfocus();

    final utils = Utils();
    utils.addSavedAddress(
      label: switch (saveAs.value) {
        'home' => 'Home',
        'friends' => 'Friends',
        _ => label.value.trim(),
      },
      flat: flat.value.trim(),
      building: building.value.trim(),
      address: address,
      latitude: lat,
      longitude: lng,
    );
    utils.setBox('is_serviceable', true);
    // TODO: send the address to the API here.

    // Extra address added from Home: no need to show registered success again.
    if (addAddress || fromHome) {
      Get.offAllNamed(Routes.DASHBOARD);
      return;
    }
    // Location added -> "You're registered!" success screen
    Get.offAllNamed(Routes.REGISTER_SUCCESS);
  }

  @override
  void onClose() {
    flatController.dispose();
    buildingController.dispose();
    labelController.dispose();
    super.onClose();
  }
}
