import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../reusability/utils/service_area.dart';
import '../../../../reusability/utils/utils.dart';
import '../../../routes/app_pages.dart';

class AddressDetailsController extends GetxController {
  final flatController = TextEditingController();
  final buildingController = TextEditingController();
  final labelController = TextEditingController();

  final flat = ''.obs;
  final building = ''.obs;
  final label = ''.obs;

  final saveAs = 'home'.obs;

  String address = '';
  double lat = 0;
  double lng = 0;
  bool fromHome = false;
  bool addAddress = false;
  bool fromYourExperts = false;
  bool isEditing = false;
  String? editAddressId;
  Map<String, dynamic>? editItem;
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
      fromYourExperts = args['fromYourExperts'] == true;
      isEditing = args['isEditing'] == true;
      editAddressId = args['editAddressId']?.toString();
      if (args['editItem'] is Map) {
        editItem = Map<String, dynamic>.from(args['editItem']);
      }
    }
    city = ServiceArea.cityOf(address);

    if (isEditing && editItem != null) {
      final f = (editItem!['flat'] ?? '').toString();
      final b = (editItem!['building'] ?? '').toString();
      final l = (editItem!['label'] ?? '').toString();

      flatController.text = f;
      flat.value = f;

      buildingController.text = b;
      building.value = b;

      final lower = l.toLowerCase();
      if (lower == 'home') {
        saveAs.value = 'home';
      } else if (lower == 'friends' || lower == 'friend') {
        saveAs.value = 'friends';
      } else if (l.isNotEmpty) {
        saveAs.value = 'other';
        labelController.text = l;
        label.value = l;
      }
    }
  }

  void onBack() => Get.back();

  void onEditArea() => Get.back();

  void selectSaveAs(String type) => saveAs.value = type;

  void onConfirm() {
    if (!canConfirm) return;
    FocusManager.instance.primaryFocus?.unfocus();

    final utils = Utils();
    final chosenLabel = switch (saveAs.value) {
      'home' => 'Home',
      'friends' => 'Friends',
      _ => label.value.trim(),
    };

    if (isEditing) {
      utils.updateSavedAddress(
        id: editAddressId ?? (editItem?['id']?.toString() ?? 'first'),
        label: chosenLabel,
        flat: flat.value.trim(),
        building: building.value.trim(),
        address: address,
        latitude: lat,
        longitude: lng,
      );
      utils.setBox('is_serviceable', true);
      Get.toNamed(
        Routes.HOME_DETAILS,
        arguments: {
          'fromHome': fromHome,
          'addAddress': addAddress,
          'isEditing': isEditing,
          'openSavedAddressSheet': true,
          'fromYourExperts': fromYourExperts,
        },
      );
      return;
    }

    utils.addSavedAddress(
      label: chosenLabel,
      flat: flat.value.trim(),
      building: building.value.trim(),
      address: address,
      latitude: lat,
      longitude: lng,
    );
    utils.setBox('is_serviceable', true);
    // TODO: send the address to the API here.

    Get.toNamed(
      Routes.HOME_DETAILS,
      arguments: {
        'fromHome': fromHome,
        'addAddress': addAddress,
        'isEditing': isEditing,
        'openSavedAddressSheet': fromHome || addAddress,
        'fromYourExperts': fromYourExperts,
      },
    );
  }

  @override
  void onClose() {
    flatController.dispose();
    buildingController.dispose();
    labelController.dispose();
    super.onClose();
  }
}
