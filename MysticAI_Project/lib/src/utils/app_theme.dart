import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class AppTheme {
  static ThemeData get mysticTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.mysticPurple,
      primaryColor: AppColors.mysticPurple,
      
      // Color Scheme
      colorScheme: const ColorScheme.dark(
        primary: AppColors.gold,
        secondary: AppColors.mysticPurple,
        surface: AppColors.mysticBlack,
        onSurface: AppColors.textPrimary,
        error: AppColors.error,
      ),

      // Text Theme
      textTheme: GoogleFonts.cinzelTextTheme().apply(
        bodyColor: AppColors.textPrimary,
        displayColor: AppColors.gold,
      ),

      // AppBar Theme
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.cinzel(
          color: AppColors.gold,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),

      // Button Themes
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.gold,
          foregroundColor: AppColors.mysticBlack, // Text color
          textStyle: GoogleFonts.cinzel(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
