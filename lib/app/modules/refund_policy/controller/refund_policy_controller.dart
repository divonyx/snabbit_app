import 'package:get/get.dart';
import '../../../data/model/refund_policy_model.dart';

class RefundPolicyController extends GetxController {
  final isLoading = false.obs;
  final policyData = Rxn<RefundPolicyData>();

  @override
  void onInit() {
    super.onInit();
    loadPolicyData();
  }

  /// Loads the refund and cancellation policy data.
  /// When API is available, fetch live policy text dynamically.
  Future<void> loadPolicyData() async {
    isLoading.value = true;
    try {
      // Future API hook:
      // final response = await apiProvider.fetchRefundPolicy();
      // policyData.value = response;

      policyData.value = _getDefaultPolicy();
    } finally {
      isLoading.value = false;
    }
  }

  RefundPolicyData _getDefaultPolicy() {
    return const RefundPolicyData(
      pageTitle: 'Refund and Cancellation Policy',
      heading: 'Refund & Cancellation Policy',
      lastUpdated: '19 July 2025',
      noticeText:
          'PLEASE READ THESE CANCELLATION AND REFUND TERMS CAREFULLY. BY SUBSCRIBING TO THE SERVICES THROUGH THE PLATFORM, YOU AGREE TO BE BOUND BY ALL OF THE BELOW CANCELLATION AND REFUND TERMS.',
      introParagraphs: [
        'This website and mobile applications under the name and style "Snabbit" (the "Platform") are operated to facilitate housekeeping and domestic support services. This document forms an integral part of the Terms of Use, and by availing services or booking slots through the Platform, you acknowledge and agree to these terms in their entirety.',
        'Please review this Cancellation and Refund Policy thoroughly before booking any service and completing payment of the applicable fee. If you do not agree to these terms, please do not proceed with scheduling or making payments on the Platform.',
      ],
      sections: [
        PolicySection(
          title: '1. APPLICABILITY AND AMENDMENT',
          items: [
            PolicySectionItem(
              itemNumber: '1.1',
              text:
                  'The Company facilitates on-demand housekeeping and domestic services via a network of verified independent service professionals ("Experts"). This Cancellation and Refund Policy applies to any fees paid by customers on the Platform.',
            ),
            PolicySectionItem(
              itemNumber: '1.2',
              text:
                  'By initiating a booking request on the Platform, you agree to be bound by the terms outlined herein. Users are advised to review these provisions before confirming reservations.',
            ),
            PolicySectionItem(
              itemNumber: '1.3',
              text:
                  'We reserve the right to amend, update, or modify this Cancellation and Refund Policy at any time. Continued usage of the Platform following changes constitutes acceptance of the amended terms.',
            ),
            PolicySectionItem(
              itemNumber: '1.4',
              text:
                  'In the event of any discrepancy or conflict between the general Terms of Use and this Cancellation and Refund Policy, the provisions of this policy shall prevail regarding cancellation and refund matters.',
            ),
          ],
        ),
        PolicySection(
          title: '2. TERMS OF CANCELLATION',
          items: [
            PolicySectionItem(
              itemNumber: '2.1',
              text:
                  'You may cancel or reschedule any service booking through the Platform up to 30 (thirty) minutes prior to the allotted time slot ("No-Cost Cancellation Period"). Prior to this cutoff, bookings may be rescheduled to another available slot on the same or next day free of charge.',
            ),
            PolicySectionItem(
              itemNumber: '2.2',
              text:
                  'If a cancellation or rescheduling request is initiated within 30 (thirty) minutes of the scheduled slot, or if the Expert arrives at the premises and is unable to gain access, a cancellation fee of up to 100% of the booking fee may be applied at the Company’s discretion.',
            ),
            PolicySectionItem(
              itemNumber: '2.3',
              text:
                  'Upon receiving a valid cancellation request within the eligible cancellation window, you may choose to receive a refund to your Snabbit wallet, credit to the original payment source, or reschedule the service to a later available slot.',
            ),
            PolicySectionItem(
              itemNumber: '2.4',
              text:
                  'In cases where cash payment was selected, any applicable late-cancellation fee will be added to the invoice and collected upon your subsequent service booking.',
            ),
            PolicySectionItem(
              itemNumber: '2.5',
              text:
                  'The Company reserves the right to cancel bookings under specific circumstances, including incomplete/incorrect address details, customer unreachability exceeding 15 minutes, or unexpected service partner unavailability.',
            ),
            PolicySectionItem(
              itemNumber: '2.6',
              text:
                  'Where a booking is cancelled by the Company due to partner unavailability or service disruptions, a full refund or complimentary reschedule will be provided immediately.',
            ),
          ],
        ),
        PolicySection(
          title: '3. TERMS OF REFUND',
          items: [
            PolicySectionItem(
              itemNumber: '3.1',
              text:
                  'Subject to the provisions herein, fees paid for completed services are non-refundable unless a verified deficiency in service delivery has occurred.',
            ),
            PolicySectionItem(
              itemNumber: '3.2',
              text:
                  'Any grievance or refund request regarding service quality or incomplete fulfillment must be raised through the Help & Support section within 3 (three) hours of the slot conclusion.',
            ),
            PolicySectionItem(
              itemNumber: '3.3',
              text:
                  'Wallet top-up recharges, promotional vouchers, bundled plan discounts, and membership plan purchases are non-refundable once activated.',
            ),
            PolicySectionItem(
              itemNumber: '3.4',
              text:
                  'In the event of duplicate transactions or proven overcharging as verified by system records, the excess amount will be refunded in full.',
            ),
            PolicySectionItem(
              itemNumber: '3.5',
              text:
                  'Approved refunds will be processed back to the customer’s Snabbit wallet or original source payment method (bank account, credit/debit card, or UPI) within 5 to 7 business days.',
            ),
            PolicySectionItem(
              itemNumber: '3.6',
              text:
                  'Payment gateway processing timelines may vary depending on the acquiring bank or financial institution.',
            ),
          ],
        ),
        PolicySection(
          title: '4. CUSTOMER SUPPORT TEAM',
          items: [
            PolicySectionItem(
              itemNumber: '',
              text:
                  'If you have any grievance or query concerning refunds or cancellation charges, you can reach out directly via the in-app Help & Support section or write to help@snabbit.com for prompt assistance.',
            ),
          ],
        ),
        PolicySection(
          title: '5. ELECTRONIC RECORD',
          items: [
            PolicySectionItem(
              itemNumber: '',
              text:
                  'This document is an electronic record generated by a computer system and does not require any physical or digital signatures.',
            ),
          ],
        ),
      ],
      footerNotice:
          'YOU HAVE READ THIS CANCELLATION AND REFUND POLICY AND AGREE TO ALL OF THE PROVISIONS CONTAINED ABOVE.',
    );
  }
}
