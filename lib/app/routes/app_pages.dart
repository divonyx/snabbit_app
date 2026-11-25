import 'package:get/get.dart';
import '../modules/splash/binding/splash_binding.dart';
import '../modules/splash/view/splash_view.dart';
import '../modules/login/binding/login_binding.dart';
import '../modules/login/view/login_view.dart';
import '../modules/otp/binding/otp_binding.dart';
import '../modules/otp/view/otp_view.dart';
import '../modules/home/binding/home_binding.dart';
import '../modules/home/view/home_view.dart';
import '../modules/register/binding/register_binding.dart';
import '../modules/register/view/register_view.dart';
import '../modules/register_success/binding/register_success_binding.dart';
import '../modules/register_success/view/register_success_view.dart';
import '../modules/location/binding/location_binding.dart';
import '../modules/location/view/location_view.dart';
import '../modules/dashboard/binding/dashboard_binding.dart';
import '../modules/dashboard/view/dashboard_view.dart';
import '../modules/refer_and_earn/binding/refer_and_earn_binding.dart';
import '../modules/refer_and_earn/view/refer_and_earn_view.dart';
import '../modules/gift_history/binding/gift_history_binding.dart';
import '../modules/gift_history/view/gift_history_view.dart';
import '../modules/select_location/binding/select_location_binding.dart';
import '../modules/select_location/view/select_location_view.dart';
import '../modules/address_details/binding/address_details_binding.dart';
import '../modules/address_details/view/address_details_view.dart';
import '../modules/home_details/binding/home_details_binding.dart';
import '../modules/home_details/view/home_details_view.dart';
import '../modules/wallet/binding/wallet_binding.dart';
import '../modules/wallet/view/wallet_view.dart';
import '../modules/add_money/binding/add_money_binding.dart';
import '../modules/add_money/view/add_money_view.dart';
import '../modules/payment_options/binding/payment_options_binding.dart';
import '../modules/payment_options/view/payment_options_view.dart';
import '../modules/wallets_payment/binding/wallets_payment_binding.dart';
import '../modules/wallets_payment/view/wallets_payment_view.dart';
import '../modules/wallets_payment/view/pay_later_view.dart';
import '../modules/net_banking/binding/net_banking_binding.dart';
import '../modules/net_banking/view/net_banking_view.dart';
import '../modules/scan_card/view/scan_card_view.dart';
import '../modules/help_and_support/binding/help_and_support_binding.dart';
import '../modules/help_and_support/view/help_and_support_view.dart';
import '../modules/manage_account/binding/manage_account_binding.dart';
import '../modules/manage_account/view/manage_account_view.dart';
import '../modules/all_offers/binding/all_offers_binding.dart';
import '../modules/all_offers/view/all_offers_view.dart';
import '../modules/terms_of_use/binding/terms_of_use_binding.dart';
import '../modules/terms_of_use/view/terms_of_use_view.dart';
import '../modules/privacy_policy/binding/privacy_policy_binding.dart';
import '../modules/privacy_policy/view/privacy_policy_view.dart';
import '../modules/refund_policy/binding/refund_policy_binding.dart';
import '../modules/refund_policy/view/refund_policy_view.dart';
import '../modules/refund_status/binding/refund_status_binding.dart';
import '../modules/refund_status/view/refund_status_view.dart';
import '../modules/schedule/binding/schedule_binding.dart';
import '../modules/schedule/view/schedule_view.dart';
import '../modules/help_and_support/view/faq_search_view.dart';
import '../modules/booking_checkout/binding/booking_checkout_binding.dart';
import '../modules/booking_checkout/view/booking_checkout_view.dart';
import '../modules/booking_failed/binding/booking_failed_binding.dart';
import '../modules/booking_failed/view/booking_failed_view.dart';
import '../modules/no_internet/binding/no_internet_binding.dart';
import '../modules/no_internet/view/no_internet_view.dart';
import '../modules/your_experts/binding/your_experts_binding.dart';
import '../modules/your_experts/view/your_experts_view.dart';
part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = _Paths.SPLASH;

  static final routes = [
    GetPage(
      name: _Paths.SPLASH,
      page: () => const SplashView(),
      binding: SplashBinding(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 350),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 400),
    ),
    GetPage(
      name: _Paths.OTP,
      page: () => const OtpView(),
      binding: OtpBinding(),
    ),
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.REGISTER,
      page: () => const RegisterView(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: _Paths.REGISTER_SUCCESS,
      page: () => const RegisterSuccessView(),
      binding: RegisterSuccessBinding(),
    ),

    GetPage(
      name: _Paths.LOCATION,
      page: () => const SelectLocationView(),
      binding: SelectLocationBinding(),
    ),

    GetPage(
      name: _Paths.LOCATION_MAP,
      page: () => const LocationView(),
      binding: LocationBinding(),
    ),
    GetPage(
      name: _Paths.ADDRESS_DETAILS,
      page: () => const AddressDetailsView(),
      binding: AddressDetailsBinding(),
    ),
    GetPage(
      name: _Paths.HOME_DETAILS,
      page: () => const HomeDetailsView(),
      binding: HomeDetailsBinding(),
    ),
    GetPage(
      name: _Paths.DASHBOARD,
      page: () => const DashboardView(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: _Paths.REFER_AND_EARN,
      page: () => const ReferAndEarnView(),
      binding: ReferAndEarnBinding(),
    ),
    GetPage(
      name: _Paths.GIFT_HISTORY,
      page: () => const GiftHistoryView(),
      binding: GiftHistoryBinding(),
    ),
    GetPage(
      name: _Paths.WALLET,
      page: () => const WalletView(),
      binding: WalletBinding(),
    ),
    GetPage(
      name: _Paths.ADD_MONEY,
      page: () => const AddMoneyView(),
      binding: AddMoneyBinding(),
    ),
    GetPage(
      name: _Paths.PAYMENT_OPTIONS,
      page: () => const PaymentOptionsView(),
      binding: PaymentOptionsBinding(),
    ),
    GetPage(
      name: _Paths.WALLETS_PAYMENT,
      page: () => const WalletsPaymentView(),
      binding: WalletsPaymentBinding(),
    ),
    GetPage(
      name: _Paths.PAY_LATER,
      page: () => const PayLaterView(),
      binding: WalletsPaymentBinding(),
    ),
    GetPage(
      name: _Paths.NET_BANKING,
      page: () => const NetBankingView(),
      binding: NetBankingBinding(),
    ),
    GetPage(name: _Paths.SCAN_CARD, page: () => const ScanCardView()),
    GetPage(
      name: _Paths.HELP_AND_SUPPORT,
      page: () => const HelpAndSupportView(),
      binding: HelpAndSupportBinding(),
    ),
    GetPage(
      name: _Paths.MANAGE_ACCOUNT,
      page: () => const ManageAccountView(),
      binding: ManageAccountBinding(),
    ),
    GetPage(
      name: _Paths.ALL_OFFERS,
      page: () => const AllOffersView(),
      binding: AllOffersBinding(),
    ),
    GetPage(
      name: _Paths.TERMS_OF_USE,
      page: () => const TermsOfUseView(),
      binding: TermsOfUseBinding(),
    ),
    GetPage(
      name: _Paths.PRIVACY_POLICY,
      page: () => const PrivacyPolicyView(),
      binding: PrivacyPolicyBinding(),
    ),
    GetPage(
      name: _Paths.REFUND_POLICY,
      page: () => const RefundPolicyView(),
      binding: RefundPolicyBinding(),
    ),
    GetPage(
      name: _Paths.REFUND_STATUS,
      page: () => const RefundStatusView(),
      binding: RefundStatusBinding(),
    ),
    GetPage(
      name: _Paths.SCHEDULE,
      page: () => const ScheduleView(),
      binding: ScheduleBinding(),
    ),
    GetPage(name: _Paths.FAQ_SEARCH, page: () => const FaqSearchView()),
    GetPage(
      name: _Paths.BOOKING_CHECKOUT,
      page: () => const BookingCheckoutView(),
      binding: BookingCheckoutBinding(),
    ),
    GetPage(
      name: _Paths.BOOKING_FAILED,
      page: () => const BookingFailedView(),
      binding: BookingFailedBinding(),
    ),
    GetPage(
      name: _Paths.NO_INTERNET,
      page: () => const NoInternetView(),
      binding: NoInternetBinding(),
    ),
    GetPage(
      name: _Paths.YOUR_EXPERTS,
      page: () => const YourExpertsView(),
      binding: YourExpertsBinding(),
    ),
  ];
}
