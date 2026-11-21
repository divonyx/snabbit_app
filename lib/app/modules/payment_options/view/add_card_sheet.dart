import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../reusability/shared/app_snackbar.dart';
import '../../../../reusability/theme/app_colors.dart';
import '../../../../reusability/utils/utils.dart';
import '../../../routes/app_pages.dart';
import '../controller/payment_options_controller.dart';

void showAddCardSheet(
  BuildContext context,
  PaymentOptionsController controller,
) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) => _AddCardSheet(controller: controller),
  );
}

class _AddCardSheet extends StatefulWidget {
  final PaymentOptionsController controller;

  const _AddCardSheet({required this.controller});

  @override
  State<_AddCardSheet> createState() => _AddCardSheetState();
}

class _AddCardSheetState extends State<_AddCardSheet> {
  final _cardController = TextEditingController();
  final _expiryController = TextEditingController();
  final _cvvController = TextEditingController();

  final _cardFocus = FocusNode();
  final _expiryFocus = FocusNode();
  final _cvvFocus = FocusNode();

  String? _cardError;
  String? _expiryError;
  String? _cvvError;

  bool _isFormValid = false;

  @override
  void initState() {
    super.initState();
    _cardFocus.addListener(() => setState(() {}));
    _expiryFocus.addListener(() => setState(() {}));
    _cvvFocus.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _cardController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    _cardFocus.dispose();
    _expiryFocus.dispose();
    _cvvFocus.dispose();
    super.dispose();
  }

  void _validate() {
    final cardDigits = _cardController.text.replaceAll(' ', '');
    final expiry = _expiryController.text.trim();
    final cvv = _cvvController.text.trim();

    String? cardErr;
    if (cardDigits.isNotEmpty && cardDigits.length < 16) {
      cardErr = 'invalid_card_number'.tr;
    }

    String? expErr;
    if (expiry.length == 5) {
      final parts = expiry.split('/');
      final m = int.tryParse(parts[0]) ?? 0;
      final y = int.tryParse(parts[1]) ?? 0;
      if (m < 1 || m > 12 || y < 24) {
        expErr = 'invalid_expiry_date'.tr;
      }
    } else if (expiry.isNotEmpty && expiry.length < 5) {
      expErr = 'invalid_expiry_date'.tr;
    }

    String? cvvErr;
    if (cvv.isNotEmpty && cvv.length < 3) {
      cvvErr = 'invalid_cvv'.tr;
    }

    final isValid =
        cardDigits.length == 16 &&
        expiry.length == 5 &&
        expErr == null &&
        cvv.length == 3 &&
        cardErr == null &&
        cvvErr == null;

    setState(() {
      _cardError = cardErr;
      _expiryError = expErr;
      _cvvError = cvvErr;
      _isFormValid = isValid;
    });
  }

  void _onPay() {
    _validate();
    if (!_isFormValid) return;

    final digits = _cardController.text.replaceAll(' ', '');
    final last4 = digits.length >= 4
        ? digits.substring(digits.length - 4)
        : '****';

    Navigator.of(context).pop();
    widget.controller.processPayment('Card (**** $last4)');
  }

  void _onNfcTap() {
    final isAllowed = Utils().getBox('nfc_permission_allowed') == true;
    if (!isAllowed) {
      _showNfcPermissionSheet();
    } else {
      _openScanCard();
    }
  }

  void _showNfcPermissionSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 32),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: const BoxDecoration(
                color: Color(0xFFFFDCE8),
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Icon(
                  Icons.contactless_outlined,
                  size: 30,
                  color: AppColors.appPrimaryColor,
                ),
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'allow_nfc_access'.tr,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'nfc_permission_desc'.tr,
              textAlign: TextAlign.center,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: const Color(0xFF64748B),
                height: 1.4,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(ctx).pop(),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: const BorderSide(color: Color(0xFFE2E8F0)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      'dont_allow'.tr,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF64748B),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Utils().setBox('nfc_permission_allowed', true);
                      Navigator.of(ctx).pop();
                      _openScanCard();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.appPrimaryColor,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      'allow'.tr,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openScanCard() async {
    final result = await Get.toNamed(Routes.SCAN_CARD);
    if (result is Map) {
      if (result['cardNumber'] != null) {
        _cardController.text = result['cardNumber'].toString();
      }
      if (result['expiry'] != null) {
        _expiryController.text = result['expiry'].toString();
      }
      _validate();
      _cvvFocus.requestFocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final maxSheetHeight = MediaQuery.of(context).size.height * 0.85;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(
                color: Color(0xFF18181B),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.close, color: Colors.white, size: 24),
            ),
          ),

          const SizedBox(height: 14),

          ConstrainedBox(
            constraints: BoxConstraints(maxHeight: maxSheetHeight),
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'add_card'.tr,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF1E293B),
                      ),
                    ),

                    const SizedBox(height: 22),

                    Text(
                      'card_number'.tr,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 13,
                        fontWeight: _cardFocus.hasFocus
                            ? FontWeight.w600
                            : FontWeight.w500,
                        color: _cardFocus.hasFocus
                            ? AppColors.appPrimaryColor
                            : const Color(0xFF64748B),
                      ),
                    ),
                    const SizedBox(height: 6),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Container(
                            height: 52,
                            decoration: BoxDecoration(
                              color: _cardFocus.hasFocus
                                  ? Colors.white
                                  : const Color(0xFFF8FAFC),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: _cardError != null
                                    ? const Color(0xFFEF4444)
                                    : _cardFocus.hasFocus
                                    ? AppColors.appPrimaryColor
                                    : const Color(0xFFE2E8F0),
                                width: _cardFocus.hasFocus ? 1.5 : 1.0,
                              ),
                            ),
                            child: Center(
                              child: TextField(
                                controller: _cardController,
                                focusNode: _cardFocus,
                                keyboardType: TextInputType.number,
                                autofocus: true,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(16),
                                  _CardNumberFormatter(),
                                ],
                                onChanged: (_) => _validate(),
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1.0,
                                  color: const Color(0xFF1E293B),
                                ),
                                decoration: const InputDecoration(
                                  hintText: '•••• •••• •••• ••••',
                                  hintStyle: TextStyle(
                                    color: Color(0xFF94A3B8),
                                    fontSize: 18,
                                    letterSpacing: 1.5,
                                  ),
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 14,
                                  ),
                                  suffixIcon: Icon(
                                    Icons.credit_card_rounded,
                                    color: Color(0xFF64748B),
                                    size: 22,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 10),

                        GestureDetector(
                          onTap: _onNfcTap,
                          child: Container(
                            width: 52,
                            height: 52,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF8FAFC),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: const Color(0xFFE2E8F0),
                              ),
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.contactless_outlined,
                                size: 26,
                                color: Color(0xFF64748B),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 6),

                    if (_cardError != null)
                      Padding(
                        padding: const EdgeInsets.only(left: 4),
                        child: Text(
                          _cardError!,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFFEF4444),
                          ),
                        ),
                      )
                    else
                      Text(
                        'tap_to_scan_card_nfc'.tr,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xFF94A3B8),
                        ),
                      ),

                    const SizedBox(height: 18),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'expiry'.tr,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 13,
                                  fontWeight: _expiryFocus.hasFocus
                                      ? FontWeight.w600
                                      : FontWeight.w500,
                                  color: _expiryFocus.hasFocus
                                      ? AppColors.appPrimaryColor
                                      : const Color(0xFF64748B),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Container(
                                height: 52,
                                decoration: BoxDecoration(
                                  color: _expiryFocus.hasFocus
                                      ? Colors.white
                                      : const Color(0xFFF8FAFC),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: _expiryError != null
                                        ? const Color(0xFFEF4444)
                                        : _expiryFocus.hasFocus
                                        ? AppColors.appPrimaryColor
                                        : const Color(0xFFE2E8F0),
                                    width: _expiryFocus.hasFocus ? 1.5 : 1.0,
                                  ),
                                ),
                                child: Center(
                                  child: TextField(
                                    controller: _expiryController,
                                    focusNode: _expiryFocus,
                                    keyboardType: TextInputType.number,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                      LengthLimitingTextInputFormatter(4),
                                      _CardExpiryFormatter(),
                                    ],
                                    onChanged: (_) => _validate(),
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: const Color(0xFF1E293B),
                                    ),
                                    decoration: const InputDecoration(
                                      hintText: 'MM/YY',
                                      hintStyle: TextStyle(
                                        color: Color(0xFF94A3B8),
                                        fontSize: 15,
                                      ),
                                      border: InputBorder.none,
                                      contentPadding: EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 14,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              if (_expiryError != null)
                                Padding(
                                  padding: const EdgeInsets.only(
                                    top: 4,
                                    left: 4,
                                  ),
                                  child: Text(
                                    _expiryError!,
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w500,
                                      color: const Color(0xFFEF4444),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 14),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'cvv'.tr,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 13,
                                  fontWeight: _cvvFocus.hasFocus
                                      ? FontWeight.w600
                                      : FontWeight.w500,
                                  color: _cvvFocus.hasFocus
                                      ? AppColors.appPrimaryColor
                                      : const Color(0xFF64748B),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Container(
                                height: 52,
                                decoration: BoxDecoration(
                                  color: _cvvFocus.hasFocus
                                      ? Colors.white
                                      : const Color(0xFFF8FAFC),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: _cvvError != null
                                        ? const Color(0xFFEF4444)
                                        : _cvvFocus.hasFocus
                                        ? AppColors.appPrimaryColor
                                        : const Color(0xFFE2E8F0),
                                    width: _cvvFocus.hasFocus ? 1.5 : 1.0,
                                  ),
                                ),
                                child: Center(
                                  child: TextField(
                                    controller: _cvvController,
                                    focusNode: _cvvFocus,
                                    keyboardType: TextInputType.number,
                                    obscureText: true,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                      LengthLimitingTextInputFormatter(3),
                                    ],
                                    onChanged: (_) => _validate(),
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: const Color(0xFF1E293B),
                                    ),
                                    decoration: const InputDecoration(
                                      hintText: 'CVV',
                                      hintStyle: TextStyle(
                                        color: Color(0xFF94A3B8),
                                        fontSize: 15,
                                      ),
                                      border: InputBorder.none,
                                      contentPadding: EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 14,
                                      ),
                                      suffixIcon: Icon(
                                        Icons.help_rounded,
                                        color: Color(0xFF94A3B8),
                                        size: 18,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              if (_cvvError != null)
                                Padding(
                                  padding: const EdgeInsets.only(
                                    top: 4,
                                    left: 4,
                                  ),
                                  child: Text(
                                    _cvvError!,
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w500,
                                      color: const Color(0xFFEF4444),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 28),

                    // Pay Button
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: _isFormValid ? _onPay : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _isFormValid
                              ? AppColors.appPrimaryColor
                              : const Color(0xFFEBECF0),
                          disabledBackgroundColor: const Color(0xFFEBECF0),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Text(
                          'pay_amount'.trParams({
                            'amount': widget.controller.formattedAmount,
                          }),
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: _isFormValid
                                ? Colors.white
                                : const Color(0xFF94A3B8),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CardNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(' ', '');
    if (digits.length > 16) return oldValue;
    final buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      if (i > 0 && i % 4 == 0) buffer.write(' ');
      buffer.write(digits[i]);
    }
    final string = buffer.toString();
    return TextEditingValue(
      text: string,
      selection: TextSelection.collapsed(offset: string.length),
    );
  }
}

class _CardExpiryFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text.replaceAll('/', '');
    if (text.length > 4) return oldValue;
    final buffer = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      if (i == 2) buffer.write('/');
      buffer.write(text[i]);
    }
    final string = buffer.toString();
    return TextEditingValue(
      text: string,
      selection: TextSelection.collapsed(offset: string.length),
    );
  }
}
