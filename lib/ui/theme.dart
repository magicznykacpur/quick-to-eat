import 'package:flutter/material.dart';

abstract final class AppColors {
  static const leaf = Color(0xFF2E9E44);
  static const lime = Color(0xFF9CCC2E);
  static const tomato = Color(0xFFE8572E);
  static const beige = Color(0xFFF7F0DC);
  static const cream = Color(0xFFFFFBF0);
}

ThemeData buildTheme() {
  final scheme =
      ColorScheme.fromSeed(
        seedColor: AppColors.leaf,
        dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
      ).copyWith(
        primary: AppColors.leaf,
        onPrimary: Colors.white,
        secondary: AppColors.lime,
        tertiary: AppColors.tomato,
        surface: AppColors.beige,
      );
  return ThemeData(
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.beige,
    appBarTheme: const AppBarTheme(backgroundColor: AppColors.beige),
    cardTheme: const CardThemeData(color: AppColors.cream, elevation: 0),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.cream,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
    ),
  );
}
