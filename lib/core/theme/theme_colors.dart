import 'package:flutter/material.dart';
import 'package:sawari/core/theme/app_colors.dart';

/// App-wide theme colors — Syau Sathi brand palette (see app_colors.dart).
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
  static const Color lighterGrey = AppColors.surfaceContainerLow;
  static const Color grey = AppColors.outline;
  static const Color midGrayColor = AppColors.border;
  static const Color darkGrey = AppColors.onSurfaceVariant;

  // ── Status ──────────────────────────────────────────────────────────────

  static const Color red = AppColors.destructive;
  static const Color darkRed = Color(0xFFB71C1C);
  static const Color green = AppColors.success;
  static const Color darkGreen = Color(0xFF0A7A6A);
  static const Color lightGreen = Color(0xFFE6FAF6);
  static const Color yellow = Color(0xFFE1AD01);
  static const Color textGreenColor = Color(0xFF0FA992);

  // ── Accent / legacy aliases ─────────────────────────────────────────────

  static const Color pinkColor = AppColors.tertiary;
  static const Color blueShadowColor = AppColors.primaryFixed;
  static const Color greenShadowColor = AppColors.primaryFixedDim;
  static const Color lightYellow = AppColors.primaryFixed;
  static const Color lightRedColor = Color(0xFFFFEBEE);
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
      100: Color(0xFFF5EAF8),
      200: Color(_accentValue),
      400: Color(0xFFA55EBE),
      700: Color(0xFF7F3F97),
    },
  );
  static const int _accentValue = 0xFFE4C4F0;

  static const MaterialColor creamMaterialColor = MaterialColor(
    _creamValue,
    <int, Color>{
      50: Color(0xFFFAF9FB),
      100: Color(0xFFF6F2F8),
      200: Color(0xFFEFE9F2),
      300: Color(0xFFE4D9E8),
      400: Color(0xFFCCBDD1),
      500: Color(_creamValue),
      600: Color(0xFF8E7198),
      700: Color(0xFF6F5478),
      800: Color(0xFF4E3956),
      900: Color(0xFF2D2032),
    },
  );
  static const int _creamValue = 0xFFF6F0F8;
}
