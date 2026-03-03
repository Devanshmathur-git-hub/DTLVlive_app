import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Sidebar
  static const Color sidebarBg = Color(0xFF1A1D2E);
  static const Color sidebarItemActive = Color(0xFFE84C4C);
  static const Color sidebarItemText = Color(0xFFB0B7C3);
  static const Color sidebarActiveText = Color(0xFFFFFFFF);
  static const Color sidebarDivider = Color(0xFF2A2D3E);

  // Main background
  static const Color mainBg = Color(0xFFF4F5F9);
  static const Color cardBg = Color(0xFFFFFFFF);

  // Text
  static const Color textPrimary = Color(0xFF1A1D2E);
  static const Color textSecondary = Color(0xFF8A94A6);
  static const Color textMuted = Color(0xFFB0B7C3);

  // Stat card accents
  static const Color accentOrange = Color(0xFFFF8C42);
  static const Color accentOrangeLight = Color(0xFFFFF3EA);
  static const Color accentBlue = Color(0xFF4E9CFF);
  static const Color accentBlueLight = Color(0xFFEAF2FF);
  static const Color accentGreen = Color(0xFF3DD598);
  static const Color accentGreenLight = Color(0xFFE8FBF4);
  static const Color accentPurple = Color(0xFF8C62FF);
  static const Color accentPurpleLight = Color(0xFFF0EBFF);

  // Logo / brand
  static const Color brandRed = Color(0xFFE84C4C);
}

class AppTheme {
  static ThemeData get theme {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.brandRed),
      scaffoldBackgroundColor: AppColors.mainBg,
      textTheme: GoogleFonts.poppinsTextTheme(),
      useMaterial3: true,
    );
  }
}
