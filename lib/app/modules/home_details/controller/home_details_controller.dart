import 'package:get/get.dart';
import '../../../../reusability/utils/utils.dart';
import '../../../routes/app_pages.dart';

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

  void _finish() => Get.offAllNamed(Routes.DASHBOARD);
}
