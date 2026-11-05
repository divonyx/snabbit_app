import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const appPrimaryColor = Color(0xFFFF1778); // Snabbit pink
  static const appPrimaryLight = Color(0xFFFFC4DC); // Disabled button pink
  static const appPrimarySoft = Color(0xFFFFF0F6); // Lock icon circle bg
  static const appSecondaryColor = Color(0xFFFFFFFF); // Page background
  static const appBackgroundColor = Color(0xFFFFFFFF);
  static const appDark = Color(0xFF000000);
  static const appTextDark = Color(0xFF2B2B2B);

  static const white = Colors.white;
  static const black = Colors.black;
  static const transparent = Colors.transparent;

  static const textMuted = Color(0xFF8A8A8A);
  static const textLight = Color(0xFFAAAAAA);
  static const hintColor = Color(0xFFB0B0B0);

  static const borderColor = Color(0xFFEDEDED);
  static const iconGrey = Color(0xFF8C8C8C);
  static const clearBg = Color(0xFFEDEDED);
  static const dotGrey = Color(0xFFA6A6A6);

  // OTP states
  static const successText = Color(0xFF1B8A4F);
  static const successBorder = Color(0xFFD5F5E8);
  static const errorText = Color(0xFFE84A4A);
  static const errorBorder = Color(0xFFFFC9C9);

  // Flag
  static const flagSaffron = Color(0xFFFF9933);
  static const flagGreen = Color(0xFF138808);
  static const flagBlue = Color(0xFF000080);

  // ---- Added for register / success / location ----
  static const buttonDisabled = Color(0xFFEBECF0); // grey disabled button
  static const clearIcon = Color(0xFF3B1C8A); // dark indigo "x" in text field
  static const chevron = Color(0xFF4B5578); // app bar back chevron

  static const successSoft = Color(0xFFD1FAE5); // "You're registered" circle
  static const successStrong = Color(0xFF1E8E52); // check badge

  static const mapBackground = Color(0xFFE1F0F4); // map bg before tiles load
  static const pinGradientStart = Color(0xFFF5137A);
  static const pinGradientEnd = Color(0xFFFF63A5);

  // Snackbars (light theme)
  static const successBg = Color(0xFFE8F8EF);
  static const errorBg = Color(0xFFFDECEC);
  static const warningBg = Color(0xFFFFF4E0);
  static const warningText = Color(0xFFB26A00);
  static const infoBg = Color(0xFFEEF2FF);
  static const infoText = Color(0xFF3B4CCA);
}
