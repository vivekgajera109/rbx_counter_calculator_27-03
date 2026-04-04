import 'package:flutter/material.dart';

class AppColors {
  // Core Colors
  static const Color white = Color(0xFFF8FAFC);
  static const Color black = Color(0xFF000000);

  // Dark Theme Backgrounds
  static const Color background = Color(0xFF1F1F1F);
  static const Color surface = Color(0xFF1E293B);
  static const Color surfaceLight = Color(0xFF334155);

  // Neon Accents
  // Neon/Gold Accents (Black & Yellow Theme)
  static const Color neonBlue = Color(0xFFFFD300); // Now Yellow
  static const Color neonPurple = Color(0xFFC9A200); // Now Gold
  static const Color neonGreen = Color(0xFFFFE29A); // Now Light Yellow
  static const Color neonPink = Color(0xFFEAB308); // Now Mustard
  static const Color neonOrange = Color(0xFFFACC15); // Now Sunflower
  static const Color accentGold = Color(0xFFFFD300); // For currency/AD tags

  // Neumorphic/Soft-Touch Surface
  static const Color neumorphicSurface = Color(0xFF1F1F1F);
  static const Color cardShadow = Color(0xFF000000);

  // Legacy name mappings (keep API compatibility)
  static const Color primary = Color(0xFF00D4FF);
  static const Color secondary = Color(0xFFA855F7);
  static const Color buttonsColor = Color(0xFF00FF88);

  // Text Colors
  static const Color textColor = Color(0xFFF8FAFC);
  static const Color subTextColor = Color(0xFF94A3B8);

  // Gradients
  static const List<Color> neonGradient = [Color(0xFFFFD300), Color(0xFFC9A200)];
  static const List<Color> greenGradient = [Color(0xFFFFD300), Color(0xFFFACC15)];
  static const List<Color> purpleGradient = [Color(0xFFEAB308), Color(0xFFC9A200)];
  static const List<Color> surfaceGradient = [Color(0xFF1E1E1E), Color(0xFF121212)];
}

class AppTheme {
  static final ThemeData theme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Inter',
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: const ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.neonBlue,
      onPrimary: AppColors.background,
      secondary: AppColors.neonPurple,
      onSecondary: AppColors.white,
      surface: AppColors.surface,
      onSurface: AppColors.textColor,
      error: Color(0xFFFF4D6A),
      onError: AppColors.white,
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: AppColors.textColor),
      displayMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w600,
          color: AppColors.textColor),
      displaySmall: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: AppColors.textColor),
      headlineLarge: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: AppColors.textColor),
      headlineMedium: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.textColor),
      headlineSmall: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: AppColors.textColor),
      titleLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: AppColors.textColor),
      titleMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: AppColors.textColor),
      titleSmall: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: AppColors.textColor),
      bodySmall: TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.w400,
        color: AppColors.subTextColor,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: AppColors.white,
      ),
      labelSmall: TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.w600,
        color: AppColors.white,
      ),
      bodyLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: AppColors.textColor),
      bodyMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: AppColors.subTextColor),
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.white,
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.white,
        fontFamily: 'Inter',
      ),
      iconTheme: IconThemeData(color: AppColors.white),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.neonBlue,
      foregroundColor: AppColors.background,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.neonBlue,
        foregroundColor: AppColors.background,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
        textStyle: const TextStyle(
          fontFamily: 'Inter',
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.surfaceLight),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.surfaceLight),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.neonBlue, width: 1.5),
      ),
      labelStyle: const TextStyle(color: AppColors.subTextColor),
      hintStyle: const TextStyle(color: AppColors.subTextColor),
    ),
    cardTheme: CardThemeData(
      color: AppColors.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
    ),
  );
}
