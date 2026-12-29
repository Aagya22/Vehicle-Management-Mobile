import 'package:flutter/material.dart';
import 'package:sawari/core/theme/app_colors.dart';

/// App-wide theme colors — SAWARI brand palette (see app_colors.dart).
class ThemeColors {
  ThemeColors._();

  // ── Primary Brand ───────────────────────────────────────────────────────

  static const Color primaryColor = AppColors.primary;
  static const Color secondaryColor = AppColors.secondary;

  // ── Basic ───────────────────────────────────────────────────────────────

  static const Color black = AppColors.onSurface;
  static const Color white = AppColors.white;
  static const Color transparent = AppColors.transparent;

  // ── Surfaces ────────────────────────────────────────────────────────────

  static const Color pageBackGroundColor = AppColors.surface;
  static const Color cardBackGroundColor = AppColors.surfaceLowest;
  static const Color highlightBackGroundColor = AppColors.primaryFixed;
  static const Color cream = AppColors.surfaceContainerLow;

  // ── Gray / neutral scale ────────────────────────────────────────────────

  static const Color lightGrey = AppColors.outlineVariant;
  static const Color lighterGrey = AppColors.surfaceContainerHighest;
  static const Color grey = AppColors.outline;
  static const Color midGrayColor = AppColors.border;
  static const Color darkGrey = AppColors.onSurfaceVariant;

  // ── Status ──────────────────────────────────────────────────────────────

  static const Color red = AppColors.destructive;
  static const Color darkRed = Color(0xFF8C1D18);
  static const Color green = AppColors.success;
  static const Color darkGreen = AppColors.successText;
  static const Color lightGreen = AppColors.successTint;
  static const Color yellow = AppColors.tertiary;
  static const Color textGreenColor = AppColors.success;

  // ── Accent / legacy aliases ─────────────────────────────────────────────

  static const Color pinkColor = AppColors.tertiary;
  static const Color blueShadowColor = AppColors.primaryFixed;
  static const Color greenShadowColor = AppColors.primaryFixedDim;
  static const Color lightYellow = AppColors.warningTint;
  static const Color lightRedColor = AppColors.errorTint;
  static const Color lightPurpleColor = AppColors.surfaceContainerHighest;
  static const Color primaryShadowColor = AppColors.primaryFixedDim;
  static const Color blueLight = AppColors.primaryFixed;
  static const Color skyBlue = AppColors.brandBright;
  static const Color primaryShade = AppColors.surface;

  static const Color shadowColor = AppColors.shadow;
  static const Color lightTextColor = AppColors.onSurfaceVariant;

  /// Hint / placeholder — muted vs typed text, still readable.
  static const Color hintTextColor = AppColors.outline;
  static const Color mascotBackground = AppColors.secondary;

  // ── Social ──────────────────────────────────────────────────────────────

  static const Color google = Color(0xFF4285F4);
  static const Color apple = AppColors.onSurface;
  static const Color facebook = Color(0xFF1877F2);

  static const double symmetricHozPadding = AppMetrics.screenPadding;

  static const MaterialColor primaryMaterialColor = AppColors.primarySwatch;

  static const MaterialColor primaryAccentColor = MaterialColor(
    _accentValue,
    <int, Color>{
      100: Color(0xFFFDF0D2),
      200: Color(_accentValue),
      400: Color(0xFFD99210),
      700: Color(0xFF8F5A00),
    },
  );
  static const int _accentValue = 0xFFF2A81D;

  /// Neutral mist scale (keeps the legacy "cream" name).
  static const MaterialColor creamMaterialColor = MaterialColor(
    _creamValue,
    <int, Color>{
      50: Color(0xFFFAFBFB),
      100: Color(0xFFF5F7F6),
      200: Color(0xFFE9EDEC),
      300: Color(0xFFDCE3E0),
      400: Color(0xFFC5D0CC),
      500: Color(_creamValue),
      600: Color(0xFF7A8A85),
      700: Color(0xFF55645F),
      800: Color(0xFF34423E),
      900: Color(0xFF14211F),
    },
  );
  static const int _creamValue = 0xFFA3B1AC;
}
