import 'package:get/get.dart';
import '../model/terms_content_model.dart';

class TermsOfUseController extends GetxController {
  final isLoading = false.obs;
  final termsData = Rxn<TermsData>();

  @override
  void onInit() {
    super.onInit();
    loadTermsData();
  }

  /// Currently loads hardcoded data matching the app terms.
  /// When API is available, swap or augment this method to fetch from backend.
  Future<void> loadTermsData() async {
    isLoading.value = true;
    try {
      // Future API integration placeholder:
      // final response = await apiProvider.fetchTermsOfUse();
      // termsData.value = response;

      termsData.value = _getHardcodedTerms();
    } finally {
      isLoading.value = false;
    }
  }

  TermsData _getHardcodedTerms() {
    return const TermsData(
      pageTitle: 'Terms of Use',
      heading: 'Terms and Conditions',
      lastUpdated: '8 July 2025',
      introParagraphs: [
        'These terms of use ("Terms") govern the use of services made available on or through https://snabbit.com/ or mobile applications \'Snabbit\' (known as, the "Platform", and together with the services made available on or through the Platform, the "Services"). These Terms also include any guidelines, additional, or supplemental terms, policies, and disclaimers made available or issued by us from time to time ("Supplemental Terms"). The Supplemental Terms form an integral part of these Terms. In the event of a conflict between these Terms and the Supplemental Terms with respect to applicable Services or a subject matter, the Supplemental Terms will prevail.',
        'The Terms constitute a binding and enforceable legal contract between Maestroedge Solutions Private Limited (a company incorporated under the Companies Act, 2013 and its affiliates ("Snabbit", "we", "us", "our" or "Company"), and you, a user of the Services, or any legal entity that books Housekeeping Services (defined below) on behalf of end-users ("you" or "your", or "User"). By using the Services, you represent and warrant that you have full legal capacity and authority to agree to abide and bind yourself to these Terms. If you represent any other person, you confirm and represent that you have the necessary power and authority to bind such person to these Terms. A User is someone who accesses or uses the Services for the purpose of sharing, displaying, hosting, publishing, transacting, or uploading information or views or pictures and includes other persons jointly participating in using the Services.',
        'By using the Services, you agree that you have read, understood, and are bound by these Terms, as amended from time to time, and that you will comply with the requirements listed here. These Terms expressly supersede any prior written agreements with you. If you do not agree to these Terms, or comply with the requirements listed here, please do not use the Services.',
      ],
      sections: [
        TermsSection(
          sectionNumber: '1.',
          title: 'SERVICES',
          items: [
            TermsSectionItem(
              marker: 'a.',
              text:
                  'The “Services” include the provision of the Platform that enables you to arrange and schedule different services for housekeeping with independent third-party service providers of those services ("Experts"). As a part of the Services, Snabbit only facilitates (i) Users to connect with the Experts onboarded with Snabbit in order to avail Housekeeping Services offered by the Experts, and (ii) the transfer of payments to Experts for the Services they render to you and collects payments on behalf of such Experts.',
            ),
            TermsSectionItem(
              marker: 'b.',
              text:
                  'The services offered by Experts are referred to as "Housekeeping Services" which includes services such as:',
              nestedItems: [
                TermsNestedItem(
                  marker: 'a.',
                  title: 'General cleaning of the premises: ',
                  description:
                      'Sweeping, mopping, vacuuming floors, dusting, wiping furniture, shelves, and other surfaces, cleaning windows, mirrors, and glass surfaces as needed;',
                ),
                TermsNestedItem(
                  marker: 'b.',
                  title: 'Dishwashing utensils: ',
                  description:
                      'Washing and drying utensils including plates, glasses, cutlery, cleaning kitchen sinks and organizing dish racks;',
                ),
                TermsNestedItem(
                  marker: 'c.',
                  title: 'Laundry assistance: ',
                  description:
                      'Washing clothes manually or using washing machines, as per the Customer’s setup, folding and arranging clean laundry;',
                ),
                TermsNestedItem(
                  marker: 'd.',
                  title: 'Bathroom cleaning: ',
                  description:
                      'scrubbing and disinfecting toilets, sinks, and shower, wiping mirrors and clearing cobwebs in bathroom spaces, mopping bathroom floors to ensure hygiene;',
                ),
                TermsNestedItem(
                  marker: 'e.',
                  title: 'Kitchen assistance: ',
                  description:
                      'Light kitchen preparation tasks such as chopping vegetables or organizing pantry items, cleaning countertops, stoves, and kitchen appliances; or',
                ),
                TermsNestedItem(
                  marker: 'f.',
                  title: null,
                  description:
                      'Any other services as maybe listed on the Platform which Expert(s) are ready to provide.',
                ),
              ],
            ),
            TermsSectionItem(
              marker: 'c.',
              text:
                  'The term "Services" offered by the Company does not include the Housekeeping. Snabbit does not provide the Housekeeping Services and is not responsible for their provision. Experts are solely liable and responsible for the Housekeeping Services that they offer or otherwise provide through the Platform. Snabbit and its affiliates do notemploy Experts, nor are Experts agents, contractors, or partners of Snabbit or its affiliates. Experts do not have the ability to bind or represent Snabbit.',
            ),
            TermsSectionItem(
              marker: 'd.',
              text:
                  'The Platform is for your personal use only, unless otherwise agreed upon in accordance with the terms of a separate agreement. Please note that the Platform is intended for use only within India. You agreethat in the event you avail the Services or Housekeeping Services from a legal jurisdiction other than the territory of India, you will be deemed to have accepted the Snabbit terms and conditions applicable to that jurisdiction.',
            ),
            TermsSectionItem(
              marker: 'e.',
              text:
                  'A key part of the Services is Snabbit\'s ability to send you text messages, electronic mails, or WhatsApp messages, including in connection with your bookings, your utilization of the Services, or as a part of its promotional and marketing strategies. While you may opt out of receiving these text messages by contacting Snabbit at help@snabbit.com, you agree and acknowledge that this may impact Snabbit\'s ability to provide the Services (or a part of the Services) to you.',
              boldHighlight: 'help@snabbit.com',
            ),
            TermsSectionItem(
              marker: 'f.',
              text:
                  'In certain instances, you may be required to furnish identification proof to avail the Services or the Housekeeping Services and hereby agree to do so. A failure to comply with this request may result in your inability to use the Services or Housekeeping Services.',
            ),
            TermsSectionItem(
              marker: 'g.',
              text:
                  'The Housekeeping Services displayed on the Platform are dependent on the availability of Experts at the time of the booking such Housekeeping Services from the Expert.',
            ),
            TermsSectionItem(
              marker: 'h.',
              text:
                  'Snabbit is continuously evolving to enhance the user experience and improve its services. You acknowledge and agree that the nature and scope of services offered on the Snabbit platform may change from time to time without prior notice.',
            ),
          ],
        ),
      ],
    );
  }
}
