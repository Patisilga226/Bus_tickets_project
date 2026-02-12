import 'package:flutter/material.dart';
import 'package:bus_ticket/core/constants/app_colors.dart';

ThemeData appTheme() {
  final base = ThemeData.light(useMaterial3: true);

  return base.copyWith(
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.darkRose,
      primary: AppColors.darkRose,
      onPrimary: AppColors.white,
      surface: AppColors.white,
      onSurface: AppColors.black,
      secondary: AppColors.greyMedium,
      error: AppColors.error,
    ),

    // --- AppBar ---
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.white,
      foregroundColor: AppColors.black,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: AppColors.black,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),

    // --- Boutons ---
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.darkRose,
        foregroundColor: AppColors.white,
        minimumSize: const Size.fromHeight(52), // Confort tactile (Fitts's Law)
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 0,
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    ),

    // --- Inputs (TextFields) ---
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.darkRose, width: 2),
      ),
      labelStyle: const TextStyle(color: AppColors.greyMedium),
    ),

    // --- Cards ---
    cardTheme: base.cardTheme.copyWith(
      color: AppColors.white,
      surfaceTintColor: AppColors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFFF5F5F5)),
      ),
    ),
  );
}