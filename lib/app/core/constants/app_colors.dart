import 'package:flutter/material.dart';

/// Brand and UI color palette matched to ShareWave design screens.
abstract final class AppColors {
  AppColors._();

  // Surfaces
  static const Color background = Color(0xFFFFFFFF);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color mintPillSurface = Color(0xFFE0F5F1);
  static const Color infoBannerSurface = Color(0xFFD5EEE9);

  // Typography
  static const Color textPrimary = Color(0xFF0B253F);
  static const Color textBrandTeal = Color(0xFF045D5D);
  static const Color textSecondary = Color(0xFF5A6D80);
  static const Color textHint = Color(0xFF6B7C8D);
  static const Color textInfoBanner = Color(0xFF4C6872);

  // Primary Teal & Wave Gradients
  static const Color tealDarkest = Color(0xFF023638);
  static const Color tealDark = Color(0xFF044F50);
  static const Color tealMid = Color(0xFF066963);
  static const Color tealAccent = Color(0xFF0D8B7C);
  static const Color tealBright = Color(0xFF15A897);
  static const Color tealSoftWave = Color(0xFF68D1C4);
  static const Color tealPaleWave = Color(0xFFAEEAE0);

  // Gold / Amber Brand Accents
  static const Color goldPrimary = Color(0xFFF5A80A);
  static const Color goldLight = Color(0xFFF9C53A);

  // Borders, Dividers & Indicators
  static const Color inputBorder = Color(0xFFDDE5EA);
  static const Color divider = Color(0xFFD4DDE3);
  static const Color dotInactive = Color(0xFFD2E4E2);
  static const Color progressTrack = Color(0xFFD1D5DB);
  static const Color errorRed = Color(0xFFD93838);

  // Cameroon Flag Colors
  static const Color cameroonGreen = Color(0xFF007A5E);
  static const Color cameroonRed = Color(0xFFCE1126);
  static const Color cameroonYellow = Color(0xFFFCD116);

  // Shared Gradients
  static const LinearGradient primaryButtonGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [tealDarkest, tealDark, tealMid],
    stops: [0.0, 0.55, 1.0],
  );

  static const LinearGradient backButtonGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0A6061), Color(0xFF023235)],
  );
}
