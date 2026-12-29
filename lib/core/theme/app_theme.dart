import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.pine).copyWith(
      primary: AppColors.pine,
      onPrimary: AppColors.white,
      surface: AppColors.surface,
      onSurface: AppColors.ink,
      error: AppColors.destructive,
    ),
    scaffoldBackgroundColor: AppColors.surface,
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(AppMetrics.controlHeight),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppMetrics.controlRadius),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppMetrics.inputRadius),
      ),
    ),
  );

  /// Placeholder until the dark design is approved.
  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.pine,
      brightness: Brightness.dark,
    ),
  );
}
