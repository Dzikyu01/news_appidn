import 'package:flutter/material.dart';

class AppColors {
  // Primary palette
  static const Color primary = Color(0xFF2196F3);
  static const Color primaryDark = Color(0xFF1976D2);
  static const Color primaryLight = Color(0xFFBBDEFB);

  // Accent / secondary
  static const Color secondary = Color(0xFF03DAC6);
  static const Color secondaryLight = Color(0xFF66FFF0);

  // Backgrounds
  static const Color background = Color(0xFFF5F5F5);
  static const Color backgroundLight = Color(0xFFF8FAFC);
  static const Color backgroundGrey = Color(0xFFF1F5F9);

  // Surfaces & errors
  static const Color surface = Colors.white;
  static const Color error = Color(0xFFB00020);

  // On-colors
  static const Color onPrimary = Colors.white;
  static const Color onSecondary = Colors.black;
  static const Color onBackground = Color(0xFF121212);
  static const Color onSurface = Color(0xFF121212);
  static const Color onError = Colors.white;

  // Text colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textTertiary = Color(0xFF9CA3AF);
  static const Color textHint = Color(0xFFBDBDBD);

  // Additional colors
  static const Color divider = Color(0xFFE0E0E0);
  static const Color cardShadow = Color(0x1A000000);

  // Yellow palette (optional)
  static const Color yellowPrimary = Color(0xFFFFD700);
  static const Color yellowDark = Color(0xFFD4AF37);
  static const Color yellowLight = Color(0xFFFFF176);

  // Gradients
  static const Gradient primaryGradient = LinearGradient(
    colors: [Color(0xFF2196F3), Color(0xFF7E57C2)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const Gradient yellowGradient = LinearGradient(
    colors: [Color(0xFFFFD700), Color(0xFFFFC107)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}


