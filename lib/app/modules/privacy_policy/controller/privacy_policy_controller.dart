import 'package:get/get.dart';
import '../model/privacy_policy_model.dart';

class PrivacyPolicyController extends GetxController {
  final isLoading = false.obs;
  final policyData = Rxn<PrivacyPolicyData>();

  @override
  void onInit() {
    super.onInit();
    loadPolicyData();
  }

  /// Loads the privacy policy content.
  /// When backend API is connected, fetch the live text from the API.
  Future<void> loadPolicyData() async {
    isLoading.value = true;
    try {
      // Future API hook:
      // final response = await apiProvider.getPrivacyPolicy();
      // policyData.value = response;

      policyData.value = _getDefaultPolicyData();
    } finally {
      isLoading.value = false;
    }
  }

  PrivacyPolicyData _getDefaultPolicyData() {
    return const PrivacyPolicyData(
      pageTitle: 'Privacy Policy',
      heading: 'Privacy policy',
      lastUpdated: '19 July 2025',
      paragraphs: [
        'The website and mobile applications of Snabbit are operated to deliver quality on-demand housekeeping and domestic services. We are dedicated to respecting and safeguarding the personal privacy of all our users and partners.',
        'This Privacy Policy describes our practices regarding the collection, storage, processing, transfer, and protection of personal data gathered when you use the Snabbit platform, mobile application, and related services.',
        'We adhere to applicable data protection regulations and industry security standards. Please review this Privacy Policy alongside our Terms of Use to understand how your information is handled prior to accessing our services.',
        'This policy applies to all users and registered experts accessing or using our application. Words such as "we", "us", and "our" refer to Snabbit, and "you" or "user" refers to any individual accessing the platform.',
        'By accessing or using our services and providing your information, you acknowledge and agree to the collection and handling of your information as outlined in this policy. If you do not agree with any terms, please discontinue using the platform.',
      ],
    );
  }
}
