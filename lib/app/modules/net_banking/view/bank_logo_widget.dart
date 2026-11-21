import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controller/net_banking_controller.dart';

class BankLogoWidget extends StatelessWidget {
  final BankItem bank;
  final double size;

  const BankLogoWidget({
    super.key,
    required this.bank,
    this.size = 38,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFFF1F5F9)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Center(
        child: _buildBankGraphic(),
      ),
    );
  }

  Widget _buildBankGraphic() {
    switch (bank.code) {
      case 'AU':
        return Container(
          width: size * 0.78,
          height: size * 0.78,
          decoration: const BoxDecoration(
            color: Color(0xFFE65100),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(
            'AU',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
        );

      case 'AIRTEL':
        return Container(
          width: size * 0.78,
          height: size * 0.78,
          decoration: const BoxDecoration(
            color: Color(0xFFE50914),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: const Icon(
            Icons.wifi_channel_rounded,
            size: 16,
            color: Colors.white,
          ),
        );

      case 'ALB':
        return Container(
          width: size * 0.78,
          height: size * 0.78,
          decoration: const BoxDecoration(
            color: Color(0xFF00A3E0),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: const Icon(
            Icons.change_history_rounded,
            size: 15,
            color: Colors.white,
          ),
        );

      case 'ANDB':
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 9,
              height: 9,
              decoration: const BoxDecoration(
                color: Color(0xFFD32F2F),
                shape: BoxShape.circle,
              ),
            ),
            Container(
              width: 9,
              height: 9,
              decoration: const BoxDecoration(
                color: Color(0xFF0D47A1),
                shape: BoxShape.circle,
              ),
            ),
          ],
        );

      case 'AXIS':
        return Image.asset(
          'assets/images/axis.png',
          width: size * 0.75,
          height: size * 0.75,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => Image.asset(
            'assets/images/AXIS.png',
            width: size * 0.75,
            height: size * 0.75,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => const Icon(
              Icons.change_history_rounded,
              size: 18,
              color: Color(0xFF880E4F),
            ),
          ),
        );

      case 'BANDHAN':
        return Container(
          width: size * 0.75,
          height: size * 0.75,
          decoration: const BoxDecoration(
            color: Color(0xFFC62828),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: const Icon(
            Icons.wb_sunny_rounded,
            size: 14,
            color: Colors.white,
          ),
        );

      case 'BBK':
        return const Icon(
          Icons.brightness_low_rounded,
          size: 20,
          color: Color(0xFFF57C00),
        );

      case 'BOB':
        return Container(
          width: size * 0.75,
          height: size * 0.75,
          decoration: BoxDecoration(
            color: const Color(0xFFF4511E),
            borderRadius: BorderRadius.circular(6),
          ),
          alignment: Alignment.center,
          child: Text(
            'B',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
        );

      case 'BOI':
        return const Icon(
          Icons.star_rounded,
          size: 22,
          color: Color(0xFFD84315),
        );

      case 'BOM':
        return Container(
          width: size * 0.75,
          height: size * 0.75,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFF1976D2), width: 1.5),
          ),
          alignment: Alignment.center,
          child: Text(
            'M',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12,
              fontWeight: FontWeight.w900,
              color: const Color(0xFF1976D2),
            ),
          ),
        );

      case 'BHARAT':
        return Container(
          width: size * 0.75,
          height: size * 0.75,
          decoration: const BoxDecoration(
            color: Color(0xFFC2185B),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(
            'B',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
        );

      case 'CANARA':
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.play_arrow_rounded, size: 14, color: Color(0xFF0288D1)),
            Icon(Icons.play_arrow_rounded, size: 14, color: Color(0xFFFBC02D)),
          ],
        );

      case 'CANARA_SYN':
        return Container(
          width: size * 0.75,
          height: size * 0.75,
          decoration: BoxDecoration(
            color: const Color(0xFFE64A19),
            borderRadius: BorderRadius.circular(4),
          ),
          alignment: Alignment.center,
          child: const Icon(
            Icons.pets_rounded,
            size: 13,
            color: Colors.white,
          ),
        );

      case 'CSB':
        return const Icon(
          Icons.all_inclusive_rounded,
          size: 18,
          color: Color(0xFF1565C0),
        );

      case 'CBI':
        return const Icon(
          Icons.add_box_rounded,
          size: 18,
          color: Color(0xFFC62828),
        );

      case 'CUB':
        return Container(
          width: size * 0.8,
          height: size * 0.8,
          alignment: Alignment.center,
          child: Text(
            'CUB',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 9,
              fontWeight: FontWeight.w900,
              color: const Color(0xFF283593),
            ),
          ),
        );

      case 'COSMOS':
        return const Icon(
          Icons.diamond_rounded,
          size: 18,
          color: Color(0xFF0277BD),
        );

      case 'DBS':
        return const Icon(
          Icons.crop_square_rounded,
          size: 18,
          color: Color(0xFFD32F2F),
        );

      case 'DCB_BIZ':
      case 'DCB':
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 1),
          decoration: BoxDecoration(
            color: const Color(0xFF0D47A1),
            borderRadius: BorderRadius.circular(3),
          ),
          child: Text(
            'DCB',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 8,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
        );

      case 'DENA':
        return Container(
          width: size * 0.75,
          height: size * 0.75,
          decoration: const BoxDecoration(
            color: Color(0xFF880E4F),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(
            'D',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
        );

      case 'DB':
        return Container(
          width: size * 0.7,
          height: size * 0.7,
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFF00186B), width: 1.5),
          ),
          alignment: Alignment.center,
          child: const Text(
            '/',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w900,
              color: Color(0xFF00186B),
            ),
          ),
        );

      case 'DHAN':
        return const Icon(
          Icons.local_fire_department_rounded,
          size: 18,
          color: Color(0xFF4A148C),
        );

      case 'EQUITAS':
        return Text(
          'equitas',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 7,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF00838F),
          ),
        );

      case 'FED':
      case 'FED_CORP':
        return const Icon(
          Icons.shield_rounded,
          size: 18,
          color: Color(0xFF0D47A1),
        );

      case 'GPB':
        return const Icon(
          Icons.account_balance_rounded,
          size: 17,
          color: Color(0xFF546E7A),
        );

      case 'HDFC':
        return Image.asset(
          'assets/images/hdfc.png',
          width: size * 0.75,
          height: size * 0.75,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => Image.asset(
            'assets/images/HDFC.png',
            width: size * 0.75,
            height: size * 0.75,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => const Icon(
              Icons.crop_square_rounded,
              size: 18,
              color: Color(0xFF004C8F),
            ),
          ),
        );

      case 'ICICI':
        return Image.asset(
          'assets/images/icici.png',
          width: size * 0.75,
          height: size * 0.75,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => Image.asset(
            'assets/images/ICICI.png',
            width: size * 0.75,
            height: size * 0.75,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => const Icon(
              Icons.radio_button_checked_rounded,
              size: 18,
              color: Color(0xFFB71C1C),
            ),
          ),
        );

      case 'IDBI':
        return Container(
          width: size * 0.75,
          height: size * 0.75,
          decoration: const BoxDecoration(
            color: Color(0xFFE65100),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: const Icon(
            Icons.spa_rounded,
            size: 14,
            color: Colors.white,
          ),
        );

      case 'IDFC':
        return Container(
          width: size * 0.75,
          height: size * 0.75,
          decoration: BoxDecoration(
            color: const Color(0xFF880E4F),
            borderRadius: BorderRadius.circular(4),
          ),
          alignment: Alignment.center,
          child: const Icon(
            Icons.menu_rounded,
            size: 13,
            color: Colors.white,
          ),
        );

      case 'INDB':
        return const Icon(
          Icons.eco_rounded,
          size: 19,
          color: Color(0xFFF57F17),
        );

      case 'IOB':
        return const Icon(
          Icons.view_in_ar_rounded,
          size: 18,
          color: Color(0xFF1565C0),
        );

      case 'INDUS':
        return const Icon(
          Icons.public_rounded,
          size: 18,
          color: Color(0xFF6A1B9A),
        );

      case 'JKB':
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.square_rounded, size: 8, color: Color(0xFF00897B)),
            Icon(Icons.square_rounded, size: 8, color: Color(0xFFD84315)),
          ],
        );

      case 'JANA':
        return Text(
          'J',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 16,
            fontWeight: FontWeight.w900,
            color: const Color(0xFFE64A19),
          ),
        );

      case 'JSB':
        return const Icon(
          Icons.assured_workload_rounded,
          size: 18,
          color: Color(0xFF8D6E63),
        );

      case 'KTK':
        return const Icon(
          Icons.star_border_purple500_rounded,
          size: 18,
          color: Color(0xFF4A148C),
        );

      case 'KVB':
        return Container(
          width: size * 0.75,
          height: size * 0.75,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFF2E7D32), width: 1.2),
          ),
          alignment: Alignment.center,
          child: Text(
            'KVB',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 7,
              fontWeight: FontWeight.w900,
              color: const Color(0xFF2E7D32),
            ),
          ),
        );

      case 'KOTAK':
        return const Icon(
          Icons.all_inclusive_rounded,
          size: 18,
          color: Color(0xFFD32F2F),
        );

      case 'LVB':
        return const Icon(
          Icons.light_mode_rounded,
          size: 18,
          color: Color(0xFFF9A825),
        );

      case 'NKGSB':
        return const Icon(
          Icons.filter_vintage_rounded,
          size: 18,
          color: Color(0xFFAD1457),
        );

      case 'OBC':
        return const Icon(
          Icons.donut_large_rounded,
          size: 18,
          color: Color(0xFF2E7D32),
        );

      case 'PAYTM':
        return Text(
          'paytm',
          style: GoogleFonts.poppins(
            fontSize: 8,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF002E6E),
          ),
        );

      case 'PNB':
        return Container(
          width: size * 0.75,
          height: size * 0.75,
          decoration: const BoxDecoration(
            color: Color(0xFF880E4F),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(
            'pnb',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 7,
              fontWeight: FontWeight.w900,
              color: const Color(0xFFF57F17),
            ),
          ),
        );

      case 'PMC':
        return const Icon(
          Icons.sync_alt_rounded,
          size: 16,
          color: Color(0xFF0277BD),
        );

      case 'PSB':
        return const Icon(
          Icons.stars_rounded,
          size: 18,
          color: Color(0xFFF9A825),
        );

      case 'RBL':
      case 'RATNAKAR':
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.layers_rounded, size: 16, color: Color(0xFF0D47A1)),
            Icon(Icons.circle, size: 6, color: Color(0xFFD32F2F)),
          ],
        );

      case 'RBS':
        return const Icon(
          Icons.grid_view_rounded,
          size: 18,
          color: Color(0xFF002B49),
        );

      case 'SARASWAT':
        return const Icon(
          Icons.shield_moon_rounded,
          size: 18,
          color: Color(0xFFE65100),
        );

      case 'SVC':
        return const Icon(
          Icons.change_circle_rounded,
          size: 18,
          color: Color(0xFF0288D1),
        );

      case 'SIB':
        return const Icon(
          Icons.fingerprint_rounded,
          size: 18,
          color: Color(0xFFC2185B),
        );

      case 'SCB':
        return const Icon(
          Icons.water_drop_rounded,
          size: 18,
          color: Color(0xFF007A33),
        );

      case 'SBI':
      case 'SBBJ':
      case 'SBH':
      case 'SBP':
        return Image.asset(
          'assets/images/sbi.png',
          width: size * 0.75,
          height: size * 0.75,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => Image.asset(
            'assets/images/SBI.png',
            width: size * 0.75,
            height: size * 0.75,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => const Icon(
              Icons.circle,
              size: 18,
              color: Color(0xFF00A3E0),
            ),
          ),
        );

      case 'SURYODAY':
        return Container(
          width: size * 0.75,
          height: size * 0.75,
          decoration: const BoxDecoration(
            color: Color(0xFFEF6C00),
            shape: BoxShape.circle,
          ),
          child: const Center(
            child: Icon(
              Icons.wb_sunny_rounded,
              size: 14,
              color: Colors.white,
            ),
          ),
        );

      case 'TMB':
        return Text(
          'TMB',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 8,
            fontWeight: FontWeight.w900,
            color: const Color(0xFFC2185B),
          ),
        );

      case 'UCO':
      case 'UCO_CORP':
        return const Icon(
          Icons.account_balance_rounded,
          size: 18,
          color: Color(0xFF1565C0),
        );

      case 'UBI_UNITED':
        return const Icon(
          Icons.verified_rounded,
          size: 18,
          color: Color(0xFF2E7D32),
        );

      case 'VIJAYA':
        return Container(
          width: size * 0.75,
          height: size * 0.75,
          decoration: const BoxDecoration(
            color: Color(0xFFC62828),
            shape: BoxShape.circle,
          ),
          child: const Center(
            child: Icon(
              Icons.local_fire_department_rounded,
              size: 14,
              color: Colors.white,
            ),
          ),
        );


      default:
        return Text(
          bank.name.isNotEmpty ? bank.name.substring(0, 1) : 'B',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 13,
            fontWeight: FontWeight.w800,
            color: bank.primaryColor,
          ),
        );
    }
  }
}
