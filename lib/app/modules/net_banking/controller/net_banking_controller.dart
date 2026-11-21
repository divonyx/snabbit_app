import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../reusability/shared/app_snackbar.dart';
import '../../../../reusability/utils/utils.dart';
import '../../../routes/app_pages.dart';
import '../../dashboard/controller/dashboard_controller.dart';
import '../../my_bookings/controller/my_bookings_controller.dart';
import '../../profile/controller/profile_controller.dart';
import '../../wallet/controller/wallet_controller.dart';

class BankItem {
  final String name;
  final String code;
  final Color primaryColor;
  final Color? secondaryColor;

  const BankItem({
    required this.name,
    required this.code,
    required this.primaryColor,
    this.secondaryColor,
  });
}

class NetBankingController extends GetxController {
  final toPayAmount = 500.obs;
  final appliedCoupon = Rxn<Map<String, dynamic>>();
  final isBooking = false.obs;
  final bookingData = Rxn<Map<String, dynamic>>();

  final searchController = TextEditingController();
  final searchQuery = ''.obs;

  final selectedPopularBank = ''.obs;
  final selectedListBank = ''.obs;
  final isProcessing = false.obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is Map) {
      if (args['amount'] != null) {
        toPayAmount.value = (num.tryParse(args['amount'].toString()) ?? 500).round();
      }
      if (args['coupon'] is Map) {
        appliedCoupon.value = Map<String, dynamic>.from(args['coupon']);
      }
      if (args['isBooking'] == true) {
        isBooking.value = true;
      }
      if (args['booking'] is Map) {
        bookingData.value = Map<String, dynamic>.from(args['booking']);
      }
    }
  }

  final allBanks = const <BankItem>[
    BankItem(
      name: 'AU Small Finance Bank',
      code: 'AU',
      primaryColor: Color(0xFFE65100),
    ),
    BankItem(
      name: 'Airtel Payments Bank',
      code: 'AIRTEL',
      primaryColor: Color(0xFFE50914),
    ),
    BankItem(
      name: 'Allahabad Bank',
      code: 'ALB',
      primaryColor: Color(0xFF00A3E0),
    ),
    BankItem(
      name: 'Andhra Bank',
      code: 'ANDB',
      primaryColor: Color(0xFF0D47A1),
      secondaryColor: Color(0xFFD32F2F),
    ),
    BankItem(
      name: 'Axis Bank',
      code: 'AXIS',
      primaryColor: Color(0xFF880E4F),
    ),
    BankItem(
      name: 'Bandhan Bank',
      code: 'BANDHAN',
      primaryColor: Color(0xFFC62828),
    ),
    BankItem(
      name: 'Bank of Bahrain and Kuwait',
      code: 'BBK',
      primaryColor: Color(0xFFF57C00),
    ),
    BankItem(
      name: 'Bank of Baroda',
      code: 'BOB',
      primaryColor: Color(0xFFF4511E),
    ),
    BankItem(
      name: 'Bank of India',
      code: 'BOI',
      primaryColor: Color(0xFFD84315),
    ),
    BankItem(
      name: 'Bank of Maharashtra',
      code: 'BOM',
      primaryColor: Color(0xFF1976D2),
    ),
    BankItem(
      name: 'Bharat Bank',
      code: 'BHARAT',
      primaryColor: Color(0xFFC2185B),
    ),
    BankItem(
      name: 'Canara Bank',
      code: 'CANARA',
      primaryColor: Color(0xFF0288D1),
      secondaryColor: Color(0xFFFBC02D),
    ),
    BankItem(
      name: 'Canara Bank (e-Syndicate)',
      code: 'CANARA_SYN',
      primaryColor: Color(0xFFE64A19),
    ),
    BankItem(
      name: 'Catholic Syrian Bank',
      code: 'CSB',
      primaryColor: Color(0xFF1565C0),
    ),
    BankItem(
      name: 'Central Bank of India',
      code: 'CBI',
      primaryColor: Color(0xFFC62828),
    ),
    BankItem(
      name: 'CityUnion',
      code: 'CUB',
      primaryColor: Color(0xFF283593),
    ),
    BankItem(
      name: 'Cosmos Bank',
      code: 'COSMOS',
      primaryColor: Color(0xFF0277BD),
    ),
    BankItem(
      name: 'DBS Bank Ltd',
      code: 'DBS',
      primaryColor: Color(0xFFD32F2F),
    ),
    BankItem(
      name: 'DCB BANK Business',
      code: 'DCB_BIZ',
      primaryColor: Color(0xFF0D47A1),
    ),
    BankItem(
      name: 'DCB Bank',
      code: 'DCB',
      primaryColor: Color(0xFF1565C0),
    ),
    BankItem(
      name: 'Dena Bank',
      code: 'DENA',
      primaryColor: Color(0xFF880E4F),
      secondaryColor: Color(0xFF1976D2),
    ),
    BankItem(
      name: 'Deutsche Bank',
      code: 'DB',
      primaryColor: Color(0xFF00186B),
    ),
    BankItem(
      name: 'Dhanlaxmi Bank',
      code: 'DHAN',
      primaryColor: Color(0xFF4A148C),
    ),
    BankItem(
      name: 'Equitas small finance bank',
      code: 'EQUITAS',
      primaryColor: Color(0xFF00838F),
    ),
    BankItem(
      name: 'Federal Bank',
      code: 'FED',
      primaryColor: Color(0xFF0D47A1),
      secondaryColor: Color(0xFFF9A825),
    ),
    BankItem(
      name: 'Federal Bank Corporate',
      code: 'FED_CORP',
      primaryColor: Color(0xFF37474F),
    ),
    BankItem(
      name: 'Gopinath Parsik bank',
      code: 'GPB',
      primaryColor: Color(0xFF546E7A),
    ),
    BankItem(
      name: 'HDFC Bank',
      code: 'HDFC',
      primaryColor: Color(0xFF004C8F),
      secondaryColor: Color(0xFFED1C24),
    ),
    BankItem(
      name: 'ICICI Bank',
      code: 'ICICI',
      primaryColor: Color(0xFFB71C1C),
      secondaryColor: Color(0xFFF57C00),
    ),
    BankItem(
      name: 'IDBI Bank',
      code: 'IDBI',
      primaryColor: Color(0xFFE65100),
    ),
    BankItem(
      name: 'IDFC Bank',
      code: 'IDFC',
      primaryColor: Color(0xFF880E4F),
    ),
    BankItem(
      name: 'Indian Bank',
      code: 'INDB',
      primaryColor: Color(0xFFF57F17),
    ),
    BankItem(
      name: 'Indian Overseas Bank',
      code: 'IOB',
      primaryColor: Color(0xFF1565C0),
    ),
    BankItem(
      name: 'IndusInd Bank',
      code: 'INDUS',
      primaryColor: Color(0xFF6A1B9A),
    ),
    BankItem(
      name: 'Jammu and Kashmir Bank',
      code: 'JKB',
      primaryColor: Color(0xFF00897B),
      secondaryColor: Color(0xFFD84315),
    ),
    BankItem(
      name: 'Jana Small Finance Bank',
      code: 'JANA',
      primaryColor: Color(0xFFE64A19),
    ),
    BankItem(
      name: 'Janata Sahakari Bank',
      code: 'JSB',
      primaryColor: Color(0xFF8D6E63),
    ),
    BankItem(
      name: 'Karnataka Bank',
      code: 'KTK',
      primaryColor: Color(0xFF4A148C),
    ),
    BankItem(
      name: 'Karur Vysya',
      code: 'KVB',
      primaryColor: Color(0xFF2E7D32),
    ),
    BankItem(
      name: 'Kotak Bank',
      code: 'KOTAK',
      primaryColor: Color(0xFFD32F2F),
      secondaryColor: Color(0xFF1565C0),
    ),
    BankItem(
      name: 'Lakshmi Vilas Bank Retail',
      code: 'LVB',
      primaryColor: Color(0xFFF9A825),
    ),
    BankItem(
      name: 'North Kanara GSB',
      code: 'NKGSB',
      primaryColor: Color(0xFFAD1457),
    ),
    BankItem(
      name: 'Oriental Bank Of Commerce',
      code: 'OBC',
      primaryColor: Color(0xFF2E7D32),
    ),
    BankItem(
      name: 'Paytm Payments Bank',
      code: 'PAYTM',
      primaryColor: Color(0xFF002E6E),
      secondaryColor: Color(0xFF00BAF2),
    ),
    BankItem(
      name: 'Punjab National Bank Retail',
      code: 'PNB',
      primaryColor: Color(0xFFF57F17),
      secondaryColor: Color(0xFF880E4F),
    ),
    BankItem(
      name: 'Punjab and Maharashtra Coop Bank',
      code: 'PMC',
      primaryColor: Color(0xFF0277BD),
      secondaryColor: Color(0xFFE65100),
    ),
    BankItem(
      name: 'Punjab and Sind Bank',
      code: 'PSB',
      primaryColor: Color(0xFFF9A825),
    ),
    BankItem(
      name: 'RBL',
      code: 'RBL',
      primaryColor: Color(0xFF0D47A1),
      secondaryColor: Color(0xFFD32F2F),
    ),
    BankItem(
      name: 'Ratnakar Bank',
      code: 'RATNAKAR',
      primaryColor: Color(0xFF0D47A1),
      secondaryColor: Color(0xFFD32F2F),
    ),
    BankItem(
      name: 'Royal Bank of Scotland',
      code: 'RBS',
      primaryColor: Color(0xFF002B49),
    ),
    BankItem(
      name: 'Saraswat Bank',
      code: 'SARASWAT',
      primaryColor: Color(0xFFE65100),
      secondaryColor: Color(0xFFD32F2F),
    ),
    BankItem(
      name: 'Shamrao Vithal Coop Bank',
      code: 'SVC',
      primaryColor: Color(0xFF0288D1),
    ),
    BankItem(
      name: 'South Indian Bank',
      code: 'SIB',
      primaryColor: Color(0xFFC2185B),
    ),
    BankItem(
      name: 'Standard Chartered Bank',
      code: 'SCB',
      primaryColor: Color(0xFF007A33),
      secondaryColor: Color(0xFF0099DA),
    ),
    BankItem(
      name: 'State Bank of Bikaner and Jaipur',
      code: 'SBBJ',
      primaryColor: Color(0xFF00A3E0),
    ),
    BankItem(
      name: 'State Bank of Hyderabad',
      code: 'SBH',
      primaryColor: Color(0xFF00A3E0),
    ),
    BankItem(
      name: 'State Bank of India',
      code: 'SBI',
      primaryColor: Color(0xFF00A3E0),
    ),
    BankItem(
      name: 'State Bank of Patiala',
      code: 'SBP',
      primaryColor: Color(0xFF00A3E0),
    ),
    BankItem(
      name: 'Suryoday Small Finance Bank',
      code: 'SURYODAY',
      primaryColor: Color(0xFFEF6C00),
    ),
    BankItem(
      name: 'Tamilnad Mercantile Bank',
      code: 'TMB',
      primaryColor: Color(0xFFC2185B),
    ),
    BankItem(
      name: 'UCO Bank',
      code: 'UCO',
      primaryColor: Color(0xFF1565C0),
    ),
    BankItem(
      name: 'UCO Bank Corporate',
      code: 'UCO_CORP',
      primaryColor: Color(0xFF37474F),
    ),
    BankItem(
      name: 'Union Bank of India',
      code: 'UBI',
      primaryColor: Color(0xFFD32F2F),
      secondaryColor: Color(0xFF1976D2),
    ),
    BankItem(
      name: 'United Bank Of India',
      code: 'UBI_UNITED',
      primaryColor: Color(0xFF2E7D32),
    ),
    BankItem(
      name: 'Vijaya Bank',
      code: 'VIJAYA',
      primaryColor: Color(0xFFC62828),
    ),
    BankItem(
      name: 'Yes Bank',
      code: 'YES',
      primaryColor: Color(0xFF0D47A1),
      secondaryColor: Color(0xFFD32F2F),
    ),
  ];

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  List<BankItem> get filteredBanks {
    final query = searchQuery.value.trim().toLowerCase();
    if (query.isEmpty) return allBanks;
    return allBanks
        .where((b) => b.name.toLowerCase().contains(query))
        .toList();
  }

  void onSearchChanged(String value) {
    searchQuery.value = value;
  }

  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
  }

  void selectPopularBank(String bank) {
    selectedListBank.value = '';
    if (selectedPopularBank.value == bank) {
      selectedPopularBank.value = '';
    } else {
      selectedPopularBank.value = bank;
    }
  }

  void selectListBank(String bankName) {
    selectedPopularBank.value = '';
    if (selectedListBank.value == bankName) {
      selectedListBank.value = '';
    } else {
      selectedListBank.value = bankName;
    }
  }

  /// Formats amount e.g. 500 -> "500", 2000 -> "2,000"
  String get formattedAmount {
    final amount = toPayAmount.value;
    final str = amount.toString();
    if (str.length <= 3) return str;
    final last3 = str.substring(str.length - 3);
    final remaining = str.substring(0, str.length - 3);
    final regExp = RegExp(r'(\d+?)(?=(\d{2})+$)');
    final formattedRemaining = remaining.replaceAllMapped(
      regExp,
      (m) => '${m[1]},',
    );
    return '$formattedRemaining,$last3';
  }

  String _getBankUrl(String bankName) {
    final lower = bankName.toLowerCase();
    if (lower.contains('state bank') ||
        lower.contains('sbi') ||
        lower.contains('sbbj') ||
        lower.contains('sbh') ||
        lower.contains('sbp')) {
      return 'https://www.onlinesbi.sbi/';
    } else if (lower.contains('hdfc')) {
      return 'https://netbanking.hdfcbank.com/netbanking/';
    } else if (lower.contains('icici')) {
      return 'https://infinity.icicibank.com/';
    } else if (lower.contains('axis')) {
      return 'https://omni.axisbank.co.in/';
    } else if (lower.contains('kotak')) {
      return 'https://netbanking.kotak.com/';
    } else if (lower.contains('baroda')) {
      return 'https://www.bobibanking.com/';
    } else if (lower.contains('punjab national') || lower.contains('pnb')) {
      return 'https://netpnb.com/';
    } else if (lower.contains('canara')) {
      return 'https://netbanking.canarabank.in/';
    } else if (lower.contains('union bank')) {
      return 'https://www.unionbankonline.co.in/';
    } else if (lower.contains('airtel')) {
      return 'https://www.airtel.in/bank/';
    } else if (lower.contains('au small')) {
      return 'https://netbanking.aubank.in/';
    } else if (lower.contains('indusind')) {
      return 'https://indusnet.indusind.com/';
    } else if (lower.contains('idbi')) {
      return 'https://inet.idbibank.co.in/';
    } else if (lower.contains('idfc')) {
      return 'https://my.idfcfirstbank.com/';
    } else if (lower.contains('bandhan')) {
      return 'https://bandhanbank.com/';
    } else if (lower.contains('rbl') || lower.contains('ratnakar')) {
      return 'https://online.rblbank.com/';
    } else if (lower.contains('yes bank')) {
      return 'https://www.yesbank.in/';
    } else if (lower.contains('federal bank')) {
      return 'https://fednetbank.com/';
    } else if (lower.contains('central bank')) {
      return 'https://www.centralbank.net.in/';
    } else if (lower.contains('bank of india')) {
      return 'https://starconnectcbs.bankofindia.com/';
    } else if (lower.contains('paytm')) {
      return 'https://www.paytmbank.com/';
    }
    return 'https://www.google.com/search?q=${Uri.encodeComponent('$bankName net banking portal login')}';
  }

  Future<void> processPayment(String bankName) async {
    if (isProcessing.value) return;
    isProcessing.value = true;

    // Show "Processing..." in the pink button for bank gateway simulation
    await Future.delayed(const Duration(milliseconds: 2000));

    if (isBooking.value) {
      final bData = bookingData.value != null
          ? Map<String, dynamic>.from(bookingData.value!)
          : <String, dynamic>{};
      bData['status'] = 'Confirmed';
      bData['paymentMethod'] = bankName;
      Utils().addBooking(bData);

      if (Get.isRegistered<MyBookingsController>()) {
        Get.find<MyBookingsController>().loadBookings();
      }

      final urlString = _getBankUrl(bankName);
      final Uri uri = Uri.parse(urlString);
      try {
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        }
      } catch (e) {
        debugPrint('Error launching bank URL: $e');
      }

      isProcessing.value = false;
      AppSnackbar.success('booking_confirmed_success'.tr);
      Get.offAllNamed(Routes.DASHBOARD);
      try {
        Get.find<DashboardController>().changeTab(1);
      } catch (_) {}
      return;
    }

    final amount = toPayAmount.value;
    final bonus = (appliedCoupon.value?['bonus'] as num?)?.toInt() ?? 0;

    // Record pending transaction in history (Image 7)
    Utils().addWalletTransaction(
      amount: amount,
      type: 'credit',
      title: 'wallet_recharge_pending'.tr,
      method: bankName,
      bonus: bonus,
      status: 'Processing',
    );

    if (Get.isRegistered<WalletController>()) {
      Get.find<WalletController>().loadWallet();
    }
    if (Get.isRegistered<ProfileController>()) {
      Get.find<ProfileController>().loadProfile();
    }

    // Redirect to the selected bank's official net banking page
    final urlString = _getBankUrl(bankName);
    final Uri uri = Uri.parse(urlString);
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      debugPrint('Error launching bank URL: $e');
    }

    isProcessing.value = false;

    // Navigate to Wallet screen where user sees the transaction entry as shown in Image 7
    Get.until((route) => route.settings.name == Routes.WALLET);
  }
}
