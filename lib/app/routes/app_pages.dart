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
import '../modules/help_and_support/binding/help_and_support_binding.dart';
import '../modules/help_and_support/view/help_and_support_view.dart';
import '../modules/manage_account/binding/manage_account_binding.dart';
import '../modules/manage_account/view/manage_account_view.dart';
import '../modules/all_offers/binding/all_offers_binding.dart';
import '../modules/all_offers/view/all_offers_view.dart';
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
    // "Select location" (search) screen
    GetPage(
      name: _Paths.LOCATION,
      page: () => const SelectLocationView(),
      binding: SelectLocationBinding(),
    ),
    // Map screen (opened from Select location)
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
  ];
}
