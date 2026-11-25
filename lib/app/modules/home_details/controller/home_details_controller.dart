import 'package:get/get.dart';
import '../../../../reusability/utils/utils.dart';
import '../../../routes/app_pages.dart';
import '../../dashboard/controller/dashboard_controller.dart';

class HomeSize {
  final String label;
  final String asset;
  final int residents;
  final int bathrooms;
  final int balconies;

  const HomeSize(
    this.label,
    this.asset,
    this.residents,
    this.bathrooms,
    this.balconies,
  );
}

/// "Home details" (after Complete Details). Continue / Skip both go to Home.
class HomeDetailsController extends GetxController {
  /// Picking a size pre-fills residents / bathrooms / balconies (editable).
  /// NOTE: values for 3 BHK are a guess (not visible in the design).
  static const sizes = [
    HomeSize('1 RK', 'assets/images/home_size_1rk.png', 1, 1, 0),
    HomeSize('1 BHK', 'assets/images/home_size_1bhk.png', 2, 1, 1),
    HomeSize('2 BHK', 'assets/images/home_size_2bhk.png', 3, 2, 1),
    HomeSize('3 BHK', 'assets/images/home_size_3bhk.png', 4, 3, 2),
    HomeSize('4 BHK', 'assets/images/home_size_4bhk.png', 5, 3, 2),
    HomeSize('4+ BHK', 'assets/images/home_size_4plus_bhk.png', 6, 4, 3),
  ];

  static const pets = ['small_dog', 'big_dog', 'cat'];

  /// -1 = nothing selected yet.
  final selectedSize = (-1).obs;
  final residents = 1.obs;
  final bathrooms = 1.obs;
  final balconies = 0.obs;
  final hasPets = false.obs;
  final selectedPet = ''.obs;

  bool openSavedAddressSheet = false;
  bool fromYourExperts = false;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    fromYourExperts = args is Map && args['fromYourExperts'] == true;
    openSavedAddressSheet = args is Map &&
        (args['openSavedAddressSheet'] == true ||
            args['isEditing'] == true ||
            args['fromHome'] == true ||
            args['addAddress'] == true);

    final existing = Utils().getBox('home_details');
    if (existing is Map) {
      final s = (existing['size'] ?? '').toString();
      final idx = sizes.indexWhere((e) => e.label == s);
      if (idx >= 0) {
        selectedSize.value = idx;
        residents.value =
            (existing['residents'] as num?)?.toInt() ?? sizes[idx].residents;
        bathrooms.value =
            (existing['bathrooms'] as num?)?.toInt() ?? sizes[idx].bathrooms;
        balconies.value =
            (existing['balconies'] as num?)?.toInt() ?? sizes[idx].balconies;
        hasPets.value = existing['pets'] == true;
        selectedPet.value = (existing['pet'] ?? '').toString();
      }
    }
  }

  bool get canContinue => selectedSize.value >= 0;

  void onBack() => Get.back();

  void selectSize(int i) {
    selectedSize.value = i;
    final s = sizes[i];
    residents.value = s.residents;
    bathrooms.value = s.bathrooms;
    balconies.value = s.balconies;
  }

  void increment(RxInt v, {int max = 20}) {
    if (v.value < max) v.value++;
  }

  void decrement(RxInt v, {required int min}) {
    if (v.value > min) v.value--;
  }

  void setPets(bool value) {
    hasPets.value = value;
    if (!value) selectedPet.value = '';
  }

  void selectPet(String key) => selectedPet.value = key;

  void onContinue() {
    if (!canContinue) return;
    Utils().setBox('home_details', {
      'size': sizes[selectedSize.value].label,
      'residents': residents.value,
      'bathrooms': bathrooms.value,
      'balconies': balconies.value,
      'pets': hasPets.value,
      'pet': selectedPet.value,
    });
    Utils().setBox('home_details_done', true);
    // TODO: send home details to the API here.
    _finish();
  }

  void onSkip() {
    Utils().setBox('home_details_done', false);
    _finish();
  }

  void _finish() {
    if (fromYourExperts) {
      Get.offAllNamed(Routes.DASHBOARD);
      if (Get.isRegistered<DashboardController>()) {
        Get.find<DashboardController>().changeTab(2);
      }
      Future.delayed(const Duration(milliseconds: 150), () {
        Get.toNamed(
          Routes.YOUR_EXPERTS,
          arguments: {'openSavedAddressSheet': openSavedAddressSheet},
        );
      });
      return;
    }
    Get.offAllNamed(
      Routes.DASHBOARD,
      arguments: {'openSavedAddressSheet': openSavedAddressSheet},
    );
  }
}
