import 'package:flutter/material.dart';

// THIS IS THE ORIGINAL CLASS - All your old files use this and will now work again.
class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF135BEC);
  static const Color background = Color(0xFF101622);
  static const Color card = Color(0xFF1E293B);
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFF94A3B8);
  static const Color error = Colors.redAccent;
}

// THIS IS THE NEW THEME LOGIC - It uses the colors from the class above.
class AppTheme {
  AppTheme._();

  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFF1F5F9), // Light grey background
    primaryColor: AppColors.primary,
    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      background: Color(0xFFF1F5F9),
      surface: Colors.white,
      onBackground: Color(0xFF1E293B), // Dark text
      onSurface: Color(0xFF1E293B),    // Dark text
      error: AppColors.error,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      iconTheme: IconThemeData(color: Color(0xFF1E293B)),
      titleTextStyle: TextStyle(
          color: Color(0xFF1E293B),
          fontFamily: 'SpaceGrotesk',
          fontWeight: FontWeight.bold,
          fontSize: 20),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.background,
    primaryColor: AppColors.primary,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primary,
      background: AppColors.background,
      surface: AppColors.card,
      onBackground: AppColors.textPrimary,
      onSurface: AppColors.textPrimary,
      error: AppColors.error,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      iconTheme: IconThemeData(color: AppColors.textPrimary),
      titleTextStyle: TextStyle(
          color: AppColors.textPrimary,
          fontFamily: 'SpaceGrotesk',
          fontWeight: FontWeight.bold,
          fontSize: 20),
    ),
  );
}