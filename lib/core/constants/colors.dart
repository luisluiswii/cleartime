import 'package:flutter/material.dart';

class AppColors {
  // New Palette - Purple/Blue Theme
  static const Color lavenderVeil = Color(0xFFE5D9F2);
  static const Color lavenderMist = Color(0xFFF5EFFF);
  static const Color periwinkle = Color(0xFFCDC1FF);
  static const Color softPeriwinkle = Color(0xFFA594F9);
  static const Color mediumSlateBlue = Color(0xFF7371FC);

  // Mapped Colors (Legacy Support)
  static const Color primaryYellow =
      lavenderMist; // Replaces 'Yellow' background with Mist
  static const Color primaryPink = softPeriwinkle;
  static const Color primaryBlue = mediumSlateBlue;

  // Colores de estado
  static const Color successGreen = Color(0xFF7BCF7B);
  static const Color warningOrange = Color(0xFFFFB347);
  static const Color errorRed = Color(0xFFFF6B6B);

  // Colores neutros
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color grey = Color(0xFF9E9E9E);
  static const Color lightGrey = Color(0xFFE0E0E0);

  // Colores de texto
  static const Color textPrimary = Color(0xFF1F1F1F); // Darker (almost black)
  static const Color textSecondary = Color(
    0xFF5A5A5A,
  ); // Darker grey for better contrast
}
