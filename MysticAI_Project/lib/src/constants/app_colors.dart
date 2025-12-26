import 'package:flutter/material.dart';

class AppColors {
  // Primary Backgrounds
  static const Color mysticPurple = Color(0xFF2E003E); // Deep background
  static const Color mysticBlack = Color(0xFF1A0024); // Darker background
  
  // Accents
  static const Color gold = Color(0xFFFFD700); // Primary accent
  static const Color goldDim = Color(0xFFC5A000); // Clicked/Dim gold
  
  // Text
  static const Color textPrimary = Color(0xFFE0E0E0);
  static const Color textSecondary = Color(0xFFAFAFAF);
  
  // Functional
  static const Color error = Color(0xFFCF6679);
  static const Color success = Color(0xFF03DAC6);
  
  // Gradients
  static const LinearGradient mysticalGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [mysticPurple, mysticBlack],
  );
}
