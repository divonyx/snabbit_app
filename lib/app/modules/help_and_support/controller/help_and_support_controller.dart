import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../reusability/shared/app_snackbar.dart';
import '../../../../reusability/utils/utils.dart';
import '../../../routes/app_pages.dart';
import '../../dashboard/controller/dashboard_controller.dart';
import '../../edit_profile/view/edit_profile_view.dart';
import '../../../data/model/faq_model.dart';
import '../view/faq_search_view.dart';
import '../view/payment_details_sheet.dart';

class HelpAndSupportController extends GetxController {
  final categories = <String>[
    'Frequently Asked',
    'Booking',
    'Account',
    'Payments',
    'Feedback',
    'Safety',
    'Home Salon',
  ];

  final selectedCategory = 'Frequently Asked'.obs;
  final expandedFaqIds = <String>{}.obs;
  final categoryViewMore = <String, bool>{}.obs;
  final searchQuery = ''.obs;

  final recentBooking = Rxn<Map<String, dynamic>>();
  final isLoadingVisits = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadRecentVisit();
  }

  Future<void> loadRecentVisit() async {
    isLoadingVisits.value = true;
    await Future.delayed(const Duration(milliseconds: 300));
    final bookings = Utils().getBookings();
    if (bookings.isNotEmpty) {
      recentBooking.value = Map<String, dynamic>.from(bookings.first);
    } else {
      recentBooking.value = null;
    }
    isLoadingVisits.value = false;
  }

  void onBookingDetails(BuildContext context, Map<String, dynamic> booking) {
    Get.toNamed(Routes.BOOKING_FAILED, arguments: booking);
  }

  void showPaymentDetails(BuildContext context, Map<String, dynamic> booking) {
    PaymentDetailsSheet.show(context, booking);
  }

  void selectCategory(String cat) {
    selectedCategory.value = cat;
  }

  void toggleFaq(String id) {
    if (expandedFaqIds.contains(id)) {
      expandedFaqIds.remove(id);
    } else {
      expandedFaqIds.add(id);
    }
  }

  bool isFaqExpanded(String id) => expandedFaqIds.contains(id);

  void toggleViewMore(String cat) {
    categoryViewMore[cat] = !(categoryViewMore[cat] ?? false);
  }

  bool isViewMore(String cat) => categoryViewMore[cat] ?? false;

  void onOtherVisits() {
    if (Get.isRegistered<DashboardController>()) {
      Get.find<DashboardController>().changeTab(1);
      Get.back();
    } else {
      Get.offAllNamed(Routes.DASHBOARD);
      Future.delayed(const Duration(milliseconds: 100), () {
        if (Get.isRegistered<DashboardController>()) {
          Get.find<DashboardController>().changeTab(1);
        }
      });
    }
  }

  void onNoActiveRefunds() {
    Get.toNamed(Routes.REFUND_STATUS);
  }

  void onSearchTap() {
    searchQuery.value = '';
    Get.to(() => const FaqSearchView());
  }

  void handleAction(FaqItem item) {
    switch (item.actionType) {
      case 'schedule':
        Get.toNamed(Routes.SCHEDULE);
        break;
      case 'refer':
        Get.toNamed(Routes.REFER_AND_EARN);
        break;
      case 'location':
        Get.toNamed(Routes.LOCATION);
        break;
      case 'refund_status':
        Get.toNamed(Routes.REFUND_STATUS);
        break;
      case 'edit_profile':
        EditProfileView.show();
        break;
      case 'email':
        openEmailClient();
        break;
      default:
        break;
    }
  }

  Future<void> openEmailClient() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'help@snabbit.com',
      query:
          'subject=Report%20a%20Safety%20Incident%20%2F%20Feedback&body=Hi%20Snabbit%20Support%2C%0A%0AI%20would%20like%20to%20report%20the%20following%20incident%2Ffeedback%3A%0A%0ABooking%20ID%3A%20%0ADetails%3A%20%0A%0A',
    );
    try {
      final launched = await launchUrl(
        emailUri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched) {
        await launchUrl(emailUri);
      }
    } catch (_) {
      AppSnackbar.info('Please send an email to help@snabbit.com');
    }
  }

  List<FaqItem> get faqsForSelectedCategory {
    final cat = selectedCategory.value;
    return allFaqs.where((f) => f.category == cat).toList();
  }

  List<FaqItem> get filteredFaqs {
    final query = searchQuery.value.trim().toLowerCase();
    if (query.isEmpty) {
      return allFaqs;
    }
    return allFaqs.where((f) {
      return f.question.toLowerCase().contains(query) ||
          f.answer.toLowerCase().contains(query);
    }).toList();
  }

  final List<FaqItem> allFaqs = const [
    FaqItem(
      id: 'faq_1',
      category: 'Frequently Asked',
      question: 'Why can’t I see any available slots?',
      answer:
          'Slots depend on Expert availability in your area. If none appear, it’s likely due to high demand – please check again later or pre-book for a future time.',
      actionButtonText: 'Book now',
      actionType: 'schedule',
    ),
    FaqItem(
      id: 'faq_2',
      category: 'Frequently Asked',
      question: 'How can I claim referral rewards?',
      answer:
          'Your reward will be auto-credited to the relevant account once you complete your first service. Referral rewards are valid for 30 days and may take up to 24 hours to reflect.\n\nReferral rewards don’t apply if the referred user is from the same address or device.',
      actionButtonText: 'Refer and Earn',
      actionType: 'refer',
    ),
    FaqItem(
      id: 'faq_3',
      category: 'Frequently Asked',
      question: 'Do you offer cleaning services for shops or commercial areas?',
      answer:
          'No. Services are available only for residential properties. Experts may also decline a booking if the location or situation feels unsafe.',
    ),
    FaqItem(
      id: 'faq_4',
      category: 'Frequently Asked',
      question: 'Is Snabbit available in my area?',
      answer:
          'Enter your address and enable location access to check availability. We currently serve selected buildings and locations, so nearby buildings may be covered even if yours isn\'t yet.',
      actionButtonText: 'Select location',
      actionType: 'location',
    ),

    FaqItem(
      id: 'booking_1',
      category: 'Booking',
      question: 'How do I schedule a booking for later?',
      answer:
          'You can select your preferred future date and time slot during the booking process to schedule services in advance.',
      actionButtonText: 'Book now',
      actionType: 'schedule',
    ),
    FaqItem(
      id: 'booking_2',
      category: 'Booking',
      question: 'How do I make daily or multiple bookings?',
      answer:
          'You can book multiple slots for consecutive days or choose recurring plans directly from the home or schedule section.',
      actionButtonText: 'Book now',
      actionType: 'schedule',
    ),
    FaqItem(
      id: 'booking_3',
      category: 'Booking',
      question: 'Will she bring cleaning materials?',
      answer:
          'Our Experts carry standard basic cleaning supplies. If you have specific preferences or supplies you would like used, you can provide them at the time of service.',
    ),
    FaqItem(
      id: 'booking_4',
      category: 'Booking',
      question: 'What is included in the service?',
      answer:
          'Standard cleaning includes dusting, sweeping, mopping, utensil washing, and bathroom cleaning as per the selected package.',
    ),
    FaqItem(
      id: 'booking_5',
      category: 'Booking',
      question: 'What is excluded from the service?',
      answer:
          'Deep specialized cleaning, exterior wall painting, high-altitude window cleaning, and heavy lifting are not covered under regular visits.',
    ),
    FaqItem(
      id: 'booking_6',
      category: 'Booking',
      question:
          'Does Snabbit provide deep cleaning or specialized cleaning services?',
      answer:
          'Currently, Snabbit specializes in daily and regular housekeeping assistance. Specialized heavy industrial deep cleaning is coming soon.',
    ),

    FaqItem(
      id: 'account_1',
      category: 'Account',
      question: 'How do I edit my profile name and details?',
      answer:
          'You can update your personal information by clicking on your profile and tapping the edit pencil icon next to your name.',
      actionButtonText: 'Edit Profile',
      actionType: 'edit_profile',
    ),
    FaqItem(
      id: 'account_2',
      category: 'Account',
      question: 'Where can I view and manage saved addresses?',
      answer:
          'Go to Profile > Account Preferences > Saved Addresses to add, edit, or remove your saved addresses.',
      actionButtonText: 'Select location',
      actionType: 'location',
    ),
    FaqItem(
      id: 'account_3',
      category: 'Account',
      question: 'How can I permanently delete my account and data?',
      answer:
          'You can request account deletion under Profile > Manage Account > Manage Data by typing "Delete" in the confirmation prompt.',
    ),
    FaqItem(
      id: 'account_4',
      category: 'Account',
      question: 'Can I log in using a different phone number?',
      answer:
          'Each account is linked to a verified mobile number via OTP. You can log out from Manage Account and log in with a new number.',
    ),

    FaqItem(
      id: 'pay_1',
      category: 'Payments',
      question: 'When will my refund be credited?',
      answer:
          'Approved refunds are credited to your Snabbit wallet instantly or to your original payment source within 5-7 business days.',
      actionButtonText: 'Check Refund Status',
      actionType: 'refund_status',
    ),
    FaqItem(
      id: 'pay_2',
      category: 'Payments',
      question: 'What payment options are available?',
      answer:
          'We support UPI, Debit/Credit cards, Net Banking, and Snabbit Wallet balance for all bookings.',
    ),
    FaqItem(
      id: 'pay_3',
      category: 'Payments',
      question: 'Where can I check my Snabbit wallet balance?',
      answer:
          'Your wallet balance is visible on the Home and Profile screens. You can tap Wallet to view history and add balance.',
    ),
    FaqItem(
      id: 'pay_4',
      category: 'Payments',
      question: 'Why did my transaction fail but money got deducted?',
      answer:
          'In case of temporary banking network issues, deducted funds are automatically reversed by your bank within 24-48 hours.',
    ),

    FaqItem(
      id: 'feed_1',
      category: 'Feedback',
      question: 'Report a safety incident',
      answer:
          'If you would like to report theft or any damage during the service, please send e-mail through the app and share the booking details along with relevant information. Our team will help you further.',
      actionButtonText: 'Email Us',
      actionType: 'email',
    ),

    FaqItem(
      id: 'safe_1',
      category: 'Safety',
      question: 'Are Snabbit Experts background-verified?',
      answer:
          'Yes, all Experts undergo identity verification and basic background screening before joining the platform.',
    ),
    FaqItem(
      id: 'safe_2',
      category: 'Safety',
      question: 'What safety guidelines are followed by Experts?',
      answer:
          'Our professionals follow strict safety and hygiene practices for residential housekeeping visits.',
    ),
    FaqItem(
      id: 'safe_3',
      category: 'Safety',
      question: 'What should I do in an emergency?',
      answer:
          'You can immediately reach our customer support via in-app help or contact the emergency helpline.',
    ),

    FaqItem(
      id: 'salon_1',
      category: 'Home Salon',
      question: 'What home salon services are offered?',
      answer:
          'We offer beauty, grooming, and salon services at home with certified beauty professionals.',
      actionButtonText: 'Book now',
      actionType: 'schedule',
    ),
    FaqItem(
      id: 'salon_2',
      category: 'Home Salon',
      question: 'Are tools and products hygienic?',
      answer:
          'Experts use single-use disposables and sanitized equipment for each client visit.',
    ),
    FaqItem(
      id: 'salon_3',
      category: 'Home Salon',
      question: 'How do I book a salon appointment?',
      answer:
          'Select Home Salon from the service categories and choose your required beauty service and time slot.',
      actionButtonText: 'Book now',
      actionType: 'schedule',
    ),
  ];
}
