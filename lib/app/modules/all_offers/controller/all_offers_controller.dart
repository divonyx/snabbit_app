import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../reusability/shared/app_snackbar.dart';
import '../../../../reusability/utils/utils.dart';
import '../../profile/controller/profile_controller.dart';

class OfferModel {
  final String code;
  final String title;
  final String description;
  final int discountAmount;

  const OfferModel({
    required this.code,
    required this.title,
    required this.description,
    this.discountAmount = 50,
  });
}

class AllOffersController extends GetxController {
  final offerCodeController = TextEditingController();
  final offerCode = ''.obs;
  final errorMessage = ''.obs;
  final appliedOffer = Rxn<OfferModel>();

  static const List<OfferModel> validOffers = [
    OfferModel(
      code: 'SNABBIT50',
      title: 'Snabbit Special',
      description: 'Flat ₹50 OFF on your first booking',
      discountAmount: 50,
    ),
    OfferModel(
      code: 'WELCOME50',
      title: 'Welcome Offer',
      description: 'Flat ₹50 OFF for new users',
      discountAmount: 50,
    ),
    OfferModel(
      code: 'FIRST50',
      title: 'First Booking Offer',
      description: 'Get ₹50 OFF on your first booking',
      discountAmount: 50,
    ),
    OfferModel(
      code: 'SAVE20',
      title: 'Special Savings',
      description: 'Save ₹50 on any service',
      discountAmount: 50,
    ),
    OfferModel(
      code: 'FLAT50',
      title: 'Flat ₹50 OFF',
      description: 'Flat ₹50 OFF on your booking',
      discountAmount: 50,
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    final savedCode = Utils().getBox('applied_offer_code');
    if (savedCode != null && savedCode.toString().isNotEmpty) {
      final match = validOffers.firstWhereOrNull(
        (o) =>
            o.code.toUpperCase() == savedCode.toString().trim().toUpperCase(),
      );
      if (match != null) {
        appliedOffer.value = match;
      }
    }
  }

  void onCodeChanged(String value) {
    offerCode.value = value;
    if (errorMessage.value.isNotEmpty) {
      errorMessage.value = '';
    }
  }

  void clearCode() {
    offerCodeController.clear();
    offerCode.value = '';
    errorMessage.value = '';
  }

  void applyOffer() {
    final code = offerCode.value.trim().toUpperCase();

    if (code.isEmpty) {
      errorMessage.value = 'enter_offer_code'.tr;
      return;
    }

    final matched = validOffers.firstWhereOrNull(
      (o) => o.code.toUpperCase() == code,
    );

    if (matched != null) {
      errorMessage.value = '';
      appliedOffer.value = matched;
      Utils().setBox('applied_offer_code', matched.code);

      if (Get.isRegistered<ProfileController>()) {
        Get.find<ProfileController>().hasActiveOffers.value = true;
      }

      AppSnackbar.success(
        'offer_applied_success'.trParams({'code': matched.code}),
      );
      offerCodeController.clear();
      offerCode.value = '';
    } else {
      errorMessage.value = 'invalid_offer_code'.tr;
    }
  }

  void removeAppliedOffer() {
    appliedOffer.value = null;
    Utils().removeBox('applied_offer_code');
    if (Get.isRegistered<ProfileController>()) {
      Get.find<ProfileController>().hasActiveOffers.value = false;
    }
    AppSnackbar.info('offer_removed'.tr);
  }

  @override
  void onClose() {
    offerCodeController.dispose();
    super.onClose();
  }
}
