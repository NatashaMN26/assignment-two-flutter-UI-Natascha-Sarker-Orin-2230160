import 'package:flutter/material.dart';

/// Shared color tokens and typography helpers matching the Figma design.
class AppColors {
  static const Color background = Color(0xFFF8FAFC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFEEF2F6);
  static const Color divider = Color(0xFFF1F5F9);

  static const Color primary = Color(0xFF2563EB);
  static const Color primaryDark = Color(0xFF1D4ED8);
  static const Color primaryLight = Color(0xFFE8F0FE);
  static const Color primaryTint = Color(0xFFEFF6FF);

  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textMuted = Color(0xFF94A3B8);

  static const Color highBg = Color(0xFFFFE4E6);
  static const Color highText = Color(0xFFE11D48);
  static const Color highBar = Color(0xFFF43F5E);

  static const Color mediumBg = Color(0xFFFEF3C7);
  static const Color mediumText = Color(0xFFD97706);
  static const Color mediumBar = Color(0xFFF59E0B);

  static const Color lowBg = Color(0xFFDCFCE7);
  static const Color lowText = Color(0xFF059669);

  static const Color greenTint = Color(0xFFECFDF5);
  static const Color greenText = Color(0xFF16A34A);

  static const Color danger = Color(0xFFDC2626);
}

class AppTheme {
  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.light,
        surface: AppColors.surface,
      ),
      fontFamily: 'Roboto',
    );
  }

  static ThemeData dark() {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: const Color(0xFF0F172A),
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.dark,
      ),
      fontFamily: 'Roboto',
    );
  }
}
