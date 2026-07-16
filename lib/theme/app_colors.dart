import 'package:flutter/material.dart';

/// Brand color tokens for 5TH Resource Recruit.
abstract final class AppColors {
  // Brand purple
  static const Color primary = Color(0xFF7030C8);
  static const Color primaryLight = Color(0xFF9D5CE9);
  static const Color primaryDark = Color(0xFF491593);
  static const Color onPrimary = Color(0xFFFFFFFF);

  // Dark (splash)
  static const Color background = Color(0xFF121212);
  static const Color surface = Color(0xFF1A1A1A);
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSubtitle = Color(0xFFBDBDBD);
  static const Color textMuted = Color(0xFF9E9E9E);

  // Light (onboarding / auth)
  static const Color backgroundLight = Color(0xFFF8FAFC);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF1F2937);
  static const Color textGrey = Color(0xFF6B7280);
  static const Color borderLight = Color(0xFFE5E7EB);
  static const Color shadow = Color(0x1A491593);
  static const Color error = Color(0xFFEF4444);
  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);

  // Dashboard semantic accents
  static const Color info = Color(0xFF3B82F6);
  static const Color accentOrange = Color(0xFFF97316);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryLight, primary],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient welcomeGradient = LinearGradient(
    colors: [primary, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient profileBannerGradient = LinearGradient(
    colors: [primaryDark, primary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
