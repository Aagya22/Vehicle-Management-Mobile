import 'package:flutter/material.dart';

/// Syau Sathi brand palette — "Colour system v2 · Himalayan Heritage"
/// (Claude Design project: Syau Sathi — Modern Landing Page → Colour system v2).
///
/// Royal apple red for action, mountain pine for trust, harvest gold for small
/// highlights, white + linen for reading. Every approved text pair passes WCAG AA.
///
/// Rules from the design:
/// - Harvest Gold is a highlight on Pine only (5.0:1) — never text on white.
/// - Illustration colours are for drawings only, never text.
/// - Status tints are always paired with the text colour noted beside them.
///
/// Field names in the "Material role aliases" block match engagement-app so the
/// shared widgets in lib/common/widgets keep working unchanged.
abstract final class AppColors {
  // ── Brand ───────────────────────────────────────────────────────────────
  /// Royal Apple · शाही स्याउ रातो — primary buttons, accent words, logo apple.
  static const Color royalApple = Color(0xFF9E1B32);

  /// Wine · वाइन रातो — hover/pressed, mountain shapes on red.
  static const Color wine = Color(0xFF7E1427);

  /// Mountain Pine · हिमाली सल्लो — headings, dark sections, footer.
  static const Color mountainPine = Color(0xFF1E3B2F);

  /// Harvest Gold · फसल सुनौलो — small highlights on Pine only.
  static const Color harvestGold = Color(0xFFD99A2B);

  /// Orchard Leaf · बगैचा पात — eyebrows, icons, success text.
  static const Color orchardLeaf = Color(0xFF4F6B43);

  /// Wheat — light text on Pine (9.2:1).
  static const Color wheat = Color(0xFFE9DFC9);

  // ── Neutrals ────────────────────────────────────────────────────────────
  static const Color white = Color(0xFFFFFFFF);

  /// Linen · सुती — alternate sections, form panels, page background.
  static const Color linen = Color(0xFFF6F1E7);

  /// Sand Line · बालुवा रेखा — borders and dividers.
  static const Color sandLine = Color(0xFFE8E0D0);

  /// Ink · मसी — body text.
  static const Color ink = Color(0xFF1B1B18);

  /// Stone · ढुङ्गा — secondary text.
  static const Color stone = Color(0xFF6B665C);

  // ── Illustration (drawings only, never text) ────────────────────────────
  static const Color glacierSky = Color(0xFFE7EDE8);
  static const Color farPeaks = Color(0xFFA9BCC4);
  static const Color terrace = Color(0xFF86A07F);
  static const Color orchardFloor = Color(0xFF5E7E57);
  static const Color ripeApple = Color(0xFFC8283A);

  // ── Status tints (background → text) ────────────────────────────────────
  static const Color successTint = Color(0xFFE6EFE1); // text: orchardLeaf
  static const Color errorTint = Color(0xFFFBE9EC); // text: royalApple
  static const Color warningTint = Color(0xFFFBF0D9); // text: amber
  static const Color amber = Color(0xFF8A5A0B);
  static const Color infoTint = Color(0xFFE5EDF3); // text: slateBlue
  static const Color slateBlue = Color(0xFF3E5E7A);

  // ── Material role aliases (engagement-app names) ────────────────────────
  static const Color primary = royalApple;
  static const Color primaryContainer = wine;
  static const Color primaryFixed = errorTint;
  static const Color primaryFixedDim = Color(0xFFE7B3BD);
  static const Color secondary = mountainPine;
  static const Color secondaryContainer = orchardLeaf;
  static const Color tertiary = harvestGold;
  static const Color tertiaryContainer = Color(0xFFF3DDB0);
  static const Color brandBright = ripeApple;

  static const Color destructive = royalApple;
  static const Color destructiveDark = Color(0xFFFF8A9B);

  static const Color surface = linen;
  static const Color surfaceLowest = white;
  static const Color surfaceContainerLow = linen;
  static const Color surfaceContainerHighest = sandLine;

  static const Color onSurface = ink;
  static const Color onSurfaceVariant = stone;
  static const Color accentText = mountainPine;

  static const Color border = sandLine;
  static const Color borderSubtle = sandLine;
  static const Color input = sandLine;
  static const Color outline = stone;
  static const Color outlineVariant = Color(0xFFD9CFBC);

  // ── Dark mode (design is light-first; dark is Pine-based) ───────────────
  static const Color darkBackground = Color(0xFF0F1F18);
  static const Color darkPage = Color(0xFF132820);
  static const Color darkCard = mountainPine;
  static const Color darkMuted = Color(0xFF26473A);
  static const Color darkBorder = Color(0xFF2F5244);
  static const Color darkInput = Color(0xFF2F5244);
  static const Color darkText = linen;
  static const Color darkTextMuted = wheat;

  static const Color black = Color(0xFF000000);
  static const Color transparent = Colors.transparent;

  static const Color success = orchardLeaf;
  static const Color shadow = Color(0x141B1B18); // ink @ 8%

  static const MaterialColor primarySwatch = MaterialColor(
    _primaryValue,
    <int, Color>{
      50: Color(0xFFFBE9EC),
      100: Color(0xFFF5C9D1),
      200: Color(0xFFE7B3BD),
      300: Color(0xFFD9707F),
      400: Color(0xFFC8283A),
      500: Color(_primaryValue),
      600: Color(0xFF8C1830),
      700: Color(0xFF7E1427),
      800: Color(0xFF5F0F1D),
      900: Color(0xFF420A14),
    },
  );
  static const int _primaryValue = 0xFF9E1B32;
}

/// Layout tokens from the design (radius 22 · 26 · 32 · pill; touch ≥ 48).
abstract final class AppMetrics {
  /// PRD: touch targets ≥ 48dp.
  static const double controlHeight = 52;
  static const double minTouch = 48;
  static const double controlRadius = 999; // pill buttons
  static const double cardRadius = 22;
  static const double sheetRadius = 26;
  static const double heroRadius = 32;
  static const double screenPadding = 16;
  static const double fieldGap = 16;
  static const double bottomBarInset = 96;
}
