import 'package:flutter/material.dart';

/// Field names in the "Material role aliases" block stay the same as in the
/// reference palette, so shared widgets keep working unchanged.
abstract final class AppColors {
  // ── Brand ───────────────────────────────────────────────────────────────
  /// Pine — primary buttons, links, active navigation.
  static const Color pine = Color(0xFF0F4C45);

  /// Deep Pine — hover / pressed.
  static const Color deepPine = Color(0xFF0A3832);

  /// Ridge — road and hill shapes on pine.
  static const Color ridge = Color(0xFF1C635A);

  /// Marigold · सयपत्री — accent, avatar, highlights.
  static const Color marigold = Color(0xFFF2A81D);

  // ── Neutrals ────────────────────────────────────────────────────────────
  static const Color white = Color(0xFFFFFFFF);

  /// Mist — page background.
  static const Color mist = Color(0xFFF5F7F6);

  /// Fog Line — borders and dividers.
  static const Color fogLine = Color(0xFFDCE3E0);

  /// Ink — headings and body text.
  static const Color ink = Color(0xFF14211F);

  /// Slate — secondary and hint text.
  static const Color slate = Color(0xFF55645F);

  /// Soft Pine — secondary buttons, selected chips, segmented controls.
  static const Color softPine = Color(0xFFE4EFEC);

  // ── Illustration (drawings and placeholders only, never text) ───────────
  static const Color imagePlaceholder = Color(0xFFDDE8E4);

  // ── Status tints (background → text) ────────────────────────────────────
  static const Color successTint = Color(0xFFE2F2E8); // text: successText
  static const Color successText = Color(0xFF14592F);
  static const Color warningTint = Color(0xFFFDF0D2); // text: warningText
  static const Color warningText = Color(0xFF714700);
  static const Color errorTint = Color(0xFFFCE8E6); // text: destructive
  static const Color neutralTint = Color(0xFFE9EDEC); // text: slate
  static const Color infoTint = Color(0xFFE5EDF3); // text: infoText
  static const Color infoText = Color(0xFF2F5572);

  // ── Material role aliases ───────────────────────────────────────────────
  static const Color primary = pine;
  static const Color primaryContainer = deepPine;
  static const Color primaryFixed = softPine;
  static const Color primaryFixedDim = Color(0xFFB5D1CA);
  static const Color secondary = marigold;
  static const Color secondaryContainer = warningTint;
  static const Color tertiary = marigold;
  static const Color tertiaryContainer = warningTint;
  static const Color brandBright = ridge;

  static const Color destructive = Color(0xFFB3261E);
  static const Color destructiveDark = Color(0xFFFFB4AB);
  static const Color warning = Color(0xFF8F5A00);
  static const Color success = Color(0xFF1D7A45);

  static const Color surface = mist;
  static const Color surfaceLowest = white;
  static const Color surfaceContainerLow = mist;
  static const Color surfaceContainerHighest = neutralTint;

  static const Color onSurface = ink;
  static const Color onSurfaceVariant = slate;
  static const Color accentText = pine;

  static const Color border = fogLine;
  static const Color borderSubtle = neutralTint;
  static const Color input = fogLine;
  static const Color outline = slate;
  static const Color outlineVariant = Color(0xFFC5D0CC);

  // ── Dark mode (proposed: the mockups are light only) ────────────────────
  static const Color darkBackground = Color(0xFF0B1614);
  static const Color darkPage = Color(0xFF0F1D1A);
  static const Color darkCard = Color(0xFF162824);
  static const Color darkMuted = Color(0xFF1F3631);
  static const Color darkBorder = Color(0xFF2C4A43);
  static const Color darkInput = Color(0xFF2C4A43);
  static const Color darkText = mist;
  static const Color darkTextMuted = Color(0xFFAFC2BC);
  static const Color darkPrimary = Color(0xFF7FCBBB);

  static const Color black = Color(0xFF000000);
  static const Color transparent = Colors.transparent;

  static const Color shadow = Color(0x1F14211F); // ink @ 12%

  static const MaterialColor primarySwatch = MaterialColor(
    _primaryValue,
    <int, Color>{
      50: Color(0xFFE4EFEC),
      100: Color(0xFFC3DBD5),
      200: Color(0xFF9CC3BA),
      300: Color(0xFF6FA69B),
      400: Color(0xFF2F776D),
      500: Color(_primaryValue),
      600: Color(0xFF0D443E),
      700: Color(0xFF0A3832),
      800: Color(0xFF072A26),
      900: Color(0xFF041B18),
    },
  );
  static const int _primaryValue = 0xFF0F4C45;
}

/// Layout tokens from the SAWARI design system.
abstract final class AppMetrics {
  static const double controlHeight = 52;
  static const double minTouch = 48;
  static const double chipRadius = 999;
  static const double inputRadius = 12;
  static const double controlRadius = 14; // buttons
  static const double cardRadius = 16;
  static const double sheetRadius = 24;
  static const double heroRadius = 24;
  static const double screenPadding = 20;
  static const double authPadding = 24;
  static const double fieldGap = 12;
  static const double bottomBarInset = 96;
}
