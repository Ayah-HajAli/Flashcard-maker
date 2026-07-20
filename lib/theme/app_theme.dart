import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const olive = Color(0xFF9B6D2C);
  static const peri = Color(0xFF799CF0);
  static const peach = Color(0xFFFBC284);
  static const blue = Color(0xFF2148CA);
  static const coral = Color(0xFFFB785A);
  static const offwhite = Color(0xFFE5EBDD);
  static const ink = Color(0xFF1B1B1B);
  static const cream = Color(0xFFFAF7EE);
}

class AppTheme {
  static TextStyle display({double size = 22, Color color = AppColors.ink}) {
    return GoogleFonts.baloo2(
      fontSize: size,
      fontWeight: FontWeight.w700,
      color: color,
    );
  }

  static TextStyle body({
    double size = 14,
    FontWeight weight = FontWeight.w500,
    Color color = AppColors.ink,
  }) {
    return GoogleFonts.poppins(
      fontSize: size,
      fontWeight: weight,
      color: color,
    );
  }

  static ThemeData themeData() {
    return ThemeData(
      scaffoldBackgroundColor: AppColors.cream,
      fontFamily: GoogleFonts.poppins().fontFamily,
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.peri),
      useMaterial3: true,
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.ink, width: 2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.ink, width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.blue, width: 2.5),
        ),
      ),
    );
  }
}
