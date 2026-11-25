part of 'app_pages.dart';

abstract class Routes {
  Routes._();

  static const SPLASH = _Paths.SPLASH;
  static const LOGIN = _Paths.LOGIN;
  static const VERIFY_OTP = _Paths.OTP;
  static const HOME = _Paths.HOME;
  static const REGISTER = _Paths.REGISTER;
  static const REGISTER_SUCCESS = _Paths.REGISTER_SUCCESS;
  static const LOCATION = _Paths.LOCATION;
  static const DASHBOARD = _Paths.DASHBOARD;
  static const REFER_AND_EARN = _Paths.REFER_AND_EARN;
  static const GIFT_HISTORY = _Paths.GIFT_HISTORY;
  static const LOCATION_MAP = _Paths.LOCATION_MAP;
  static const ADDRESS_DETAILS = _Paths.ADDRESS_DETAILS;
  static const HOME_DETAILS = _Paths.HOME_DETAILS;
  static const WALLET = _Paths.WALLET;
  static const ADD_MONEY = _Paths.ADD_MONEY;
  static const PAYMENT_OPTIONS = _Paths.PAYMENT_OPTIONS;
  static const WALLETS_PAYMENT = _Paths.WALLETS_PAYMENT;
  static const PAY_LATER = _Paths.PAY_LATER;
  static const NET_BANKING = _Paths.NET_BANKING;
  static const SCAN_CARD = _Paths.SCAN_CARD;
  static const HELP_AND_SUPPORT = _Paths.HELP_AND_SUPPORT;
  static const MANAGE_ACCOUNT = _Paths.MANAGE_ACCOUNT;
  static const ALL_OFFERS = _Paths.ALL_OFFERS;
  static const TERMS_OF_USE = _Paths.TERMS_OF_USE;
  static const PRIVACY_POLICY = _Paths.PRIVACY_POLICY;
  static const REFUND_POLICY = _Paths.REFUND_POLICY;
  static const REFUND_STATUS = _Paths.REFUND_STATUS;
  static const SCHEDULE = _Paths.SCHEDULE;
  static const FAQ_SEARCH = _Paths.FAQ_SEARCH;
  static const BOOKING_CHECKOUT = _Paths.BOOKING_CHECKOUT;
  static const BOOKING_FAILED = _Paths.BOOKING_FAILED;
  static const NO_INTERNET = _Paths.NO_INTERNET;
  static const YOUR_EXPERTS = _Paths.YOUR_EXPERTS;
}

abstract class _Paths {
  _Paths._();

  static const SPLASH = '/splash';
  static const LOGIN = '/login';
  static const OTP = '/otp';
  static const HOME = '/home';
  static const REGISTER = '/register';
  static const REGISTER_SUCCESS = '/register-success';
  static const LOCATION = '/location';
  static const DASHBOARD = '/dashboard';
  static const REFER_AND_EARN = '/refer-and-earn';
  static const GIFT_HISTORY = '/gift-history';
  static const LOCATION_MAP = '/location-map';
  static const ADDRESS_DETAILS = '/address-details';
  static const HOME_DETAILS = '/home-details';
  static const WALLET = '/wallet';
  static const ADD_MONEY = '/add-money';
  static const PAYMENT_OPTIONS = '/payment-options';
  static const WALLETS_PAYMENT = '/wallets-payment';
  static const PAY_LATER = '/pay-later';
  static const NET_BANKING = '/net-banking';
  static const SCAN_CARD = '/scan-card';
  static const HELP_AND_SUPPORT = '/help-and-support';
  static const MANAGE_ACCOUNT = '/manage-account';
  static const ALL_OFFERS = '/all-offers';
  static const TERMS_OF_USE = '/terms-of-use';
  static const PRIVACY_POLICY = '/privacy-policy';
  static const REFUND_POLICY = '/refund-policy';
  static const REFUND_STATUS = '/refund-status';
  static const SCHEDULE = '/schedule';
  static const FAQ_SEARCH = '/faq-search';
  static const BOOKING_CHECKOUT = '/booking-checkout';
  static const BOOKING_FAILED = '/booking-failed';
  static const NO_INTERNET = '/no-internet';
  static const YOUR_EXPERTS = '/your-experts';
}
