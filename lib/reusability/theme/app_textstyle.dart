import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyle {
  AppTextStyle._();

  static TextStyle get size12RegularAppBlackText => GoogleFonts.plusJakartaSans(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textMuted,
  );

  static TextStyle get size12MediumAppBlackText => GoogleFonts.plusJakartaSans(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.appTextDark,
  );

  static TextStyle get size14RegularAppBlackText => GoogleFonts.plusJakartaSans(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textMuted,
  );

  static TextStyle get size14MediumAppBlackText => GoogleFonts.plusJakartaSans(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.appTextDark,
  );

  static TextStyle get size16MediumAppBlackText => GoogleFonts.plusJakartaSans(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.appTextDark,
  );

  static TextStyle get size16SemiBoldWhiteText => GoogleFonts.plusJakartaSans(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  static TextStyle get size18MediumAppBlackText => GoogleFonts.plusJakartaSans(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    color: AppColors.appTextDark,
  );

  static TextStyle get size22MediumAppBlackText => GoogleFonts.plusJakartaSans(
    fontSize: 22,
    fontWeight: FontWeight.w500,
    color: AppColors.appTextDark,
  );

  static TextStyle get size24BoldAppBlackText => GoogleFonts.plusJakartaSans(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.appTextDark,
  );

  static TextStyle get size28BoldAppBlackText => GoogleFonts.plusJakartaSans(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: AppColors.appTextDark,
  );

  /// Brand wordmark "Snabbit"
  static TextStyle brandLogo({double size = 56}) => GoogleFonts.plusJakartaSans(
    fontSize: size,
    fontWeight: FontWeight.w800,
    letterSpacing: -1.5,
    color: AppColors.appPrimaryColor,
  );
}
