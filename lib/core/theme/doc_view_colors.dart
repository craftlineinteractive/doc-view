import 'package:flutter/material.dart';

/// Exact color tokens defined in docs/redesign/01_design_tokens.md
abstract final class DocViewColors {
  // --- Light Palette ---
  static const Color backgroundLight = Color(0xFFF2F2F7);
  static const Color headerGradientStartLight = Color(0xFFF2F2F7);
  static const Color headerGradientEndLight = Color(0xFFF2F2F7);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceHoverLight = Color(0xFFE9E9EE);
  static const Color surfaceAltLight = Color(0xFFF9F9FB);
  static const Color dividerBandLight = Color(0xFFE9E9EE);
  static const Color hairlineLight = Color(0xFFE2E2E8);
  static const Color textPrimaryLight = Color(0xFF111114);
  static const Color textSecondaryLight = Color(0xFF63636B);
  static const Color sectionHeaderLight = Color(0xFF63636B);
  static const Color primaryBlue = Color(0xFF1A66E8);
  static const Color interactiveBlue = Color(0xFF2F7BEA);
  static const Color blueTintLight = Color(0xFFE5EEFD);
  static const Color sheetScrimLight = Color(0x7311141C); // rgba(17, 20, 28, 0.45)
  static const Color readerCanvasLight = Color(0xFFE9E9EE);
  static const Color skeletonBaseLight = Color(0xFFE4E4EA);
  static const Color skeletonHighlightLight = Color(0xFFF1F1F5);

  /// Bottom sheets and dialogs. In dark mode one step above the black page, so
  /// cards inside a sheet still stand out.
  static const Color sheetLight = backgroundLight;
  static const Color sheetDark = Color(0xFF141416);

  // --- Accents for the small rounded icons in Settings ---
  static const Color accentGreen = Color(0xFF34C759);
  static const Color accentOrange = Color(0xFFFF9500);
  static const Color accentPink = Color(0xFFFF2D55);
  static const Color accentPurple = Color(0xFFAF52DE);
  static const Color accentIndigo = Color(0xFF5856D6);
  static const Color accentTeal = Color(0xFF30B0C7);
  static const Color accentGray = Color(0xFF8E8E93);

  // --- Dark Palette (black with neutral grays) ---
  static const Color backgroundDark = Color(0xFF000000);
  static const Color headerGradientStartDark = Color(0xFF000000);
  static const Color headerGradientEndDark = Color(0xFF000000);
  static const Color surfaceDark = Color(0xFF1C1C1E);
  static const Color surfaceHoverDark = Color(0xFF2C2C2E);
  static const Color surfaceAltDark = Color(0xFF242426);
  static const Color dividerBandDark = Color(0xFF1C1C1E);
  /// Neutral hairline: 12 % white over dark background, no blue cast.
  static const Color hairlineDark = Color(0x1FFFFFFF);
  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xFFA1A1A8);
  /// Neutral section header – same hue as textSecondaryDark, slightly lighter.
  static const Color sectionHeaderDark = Color(0xFFA1A1A8);
  static const Color primaryButtonDark = Color(0xFF1A66E8);
  static const Color activeBlueDark = Color(0xFF4D8FF7);
  static const Color blueTintDark = Color(0xFF1B2F55);
  static const Color sheetScrimDark = Color(0xA60A0C12); // rgba(10, 12, 18, 0.65)
  static const Color readerCanvasDark = Color(0xFF0A0A0B);
  static const Color skeletonBaseDark = Color(0xFF2C2C2E);
  static const Color skeletonHighlightDark = Color(0xFF3A3A3C);

  // --- File Type Signifiers ---
  static const Color pdfSolid = Color(0xFFE02B2B);
  static const Color pdfTintLight = Color(0xFFFDE8E8);
  static const Color pdfTintDark = Color(0xFF3A1E22);

  static const Color wordSolid = Color(0xFF1E5FD8);
  static const Color wordTintLight = Color(0xFFEDF3FD);
  static const Color wordTintDark = Color(0xFF1B2A4A);

  static const Color excelSolid = Color(0xFF1E9E4F);
  static const Color excelTintLight = Color(0xFFEEF9F2);
  static const Color excelTintDark = Color(0xFF173324);

  static const Color pptSolid = Color(0xFFF26B1D);
  static const Color pptTintLight = Color(0xFFFEF0E8);
  static const Color pptTintDark = Color(0xFF38251B);

  static const Color txtSolid = Color(0xFF5B6B9A);
  static const Color txtTintLight = Color(0xFFEFF1F7);
  static const Color txtTintDark = Color(0xFF242838);

  static const Color imageSolid = Color(0xFFFFA000);
  static const Color imageTintLight = Color(0xFFFFF8E6);
  static const Color imageTintDark = Color(0xFF38311B);

  static const Color folderSolid = Color(0xFF2F7BEA);
  static const Color folderTintLight = Color(0xFFE8F0FE);
  static const Color folderTintDark = Color(0xFF1E2A45);

  // --- Semantic Feedback ---
  static const Color success = Color(0xFF1FA971);
  static const Color successTintLight = Color(0xFFE8F8F0);
  static const Color successTintDark = Color(0xFF1B3B2B);

  static const Color warning = Color(0xFFF5A524);
  static const Color warningTintLight = Color(0xFFFEF6E9);
  static const Color warningTintDark = Color(0xFF3A2E19);

  static const Color error = Color(0xFFE5484D);
  static const Color errorTintLight = Color(0xFFFDE8E9);
  static const Color errorTintDark = Color(0xFF3E1C1E);

  // --- Premium & Subscriptions ---
  static const Color premiumGold = Color(0xFFFFB800);
  static const Color premiumGoldDark = Color(0xFFE5A500);
  static const Color premiumGoldSurface = Color(0xFFFFF8E7);
  static const Color premiumGoldSurfaceDark = Color(0xFF332600);
}

