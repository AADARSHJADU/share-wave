import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

/// App typography built with Nunito (headings, display titles, brand lockup)
/// and Plus Jakarta Sans (subtitles, body copy, buttons, labels, hints, captions).
abstract final class AppTextStyles {
  AppTextStyles._();

  // --- Nunito (Headings, Display Titles, Brand Wordmark) ---

  static TextStyle displayTitle({
    Color color = AppColors.textPrimary,
    double fontSize = 28,
    FontWeight fontWeight = FontWeight.w800,
    double height = 1.22,
  }) {
    return GoogleFonts.nunito(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: height,
      letterSpacing: -0.3,
    );
  }

  static TextStyle loginTitle({
    Color color = AppColors.textPrimary,
  }) {
    return GoogleFonts.nunito(
      color: color,
      fontSize: 32,
      fontWeight: FontWeight.w800,
      height: 1.15,
      letterSpacing: -0.4,
    );
  }

  static TextStyle brandWordmark({
    Color color = AppColors.textBrandTeal,
    double fontSize = 27,
  }) {
    return GoogleFonts.nunito(
      color: color,
      fontSize: fontSize,
      fontWeight: FontWeight.w800,
      height: 1.1,
      letterSpacing: -0.5,
    );
  }

  // --- Plus Jakarta Sans (Subtitles, Body, Buttons, Inputs, Captions) ---

  static TextStyle buttonLabel({
    Color color = Colors.white,
    double fontSize = 15.5,
  }) {
    return GoogleFonts.plusJakartaSans(
      color: color,
      fontSize: fontSize,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.1,
    );
  }

  static TextStyle fieldLabel({
    Color color = AppColors.textPrimary,
  }) {
    return GoogleFonts.plusJakartaSans(
      color: color,
      fontSize: 14.5,
      fontWeight: FontWeight.w700,
    );
  }

  static TextStyle countryCode({
    Color color = AppColors.textPrimary,
  }) {
    return GoogleFonts.plusJakartaSans(
      color: color,
      fontSize: 14.5,
      fontWeight: FontWeight.w700,
    );
  }

  static TextStyle chipLabel({
    Color color = AppColors.textPrimary,
    double fontSize = 13.5,
    FontWeight fontWeight = FontWeight.w600,
  }) {
    return GoogleFonts.plusJakartaSans(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
    );
  }

  static TextStyle bodySubtitle({
    Color color = AppColors.textSecondary,
    double fontSize = 14.5,
    double height = 1.5,
    FontWeight fontWeight = FontWeight.w500,
  }) {
    return GoogleFonts.plusJakartaSans(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: height,
    );
  }

  static TextStyle inputText({
    Color color = AppColors.textPrimary,
  }) {
    return GoogleFonts.plusJakartaSans(
      color: color,
      fontSize: 14.5,
      fontWeight: FontWeight.w600,
    );
  }

  static TextStyle inputHint({
    Color color = AppColors.textHint,
    double fontSize = 13.5,
  }) {
    return GoogleFonts.plusJakartaSans(
      color: color,
      fontSize: fontSize,
      fontWeight: FontWeight.w500,
    );
  }

  static TextStyle caption({
    Color color = AppColors.textSecondary,
    double fontSize = 13,
    FontWeight fontWeight = FontWeight.w500,
  }) {
    return GoogleFonts.plusJakartaSans(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
    );
  }

  static TextStyle infoBanner({
    Color color = AppColors.textInfoBanner,
  }) {
    return GoogleFonts.plusJakartaSans(
      color: color,
      fontSize: 12.5,
      fontWeight: FontWeight.w500,
      height: 1.35,
    );
  }
}
