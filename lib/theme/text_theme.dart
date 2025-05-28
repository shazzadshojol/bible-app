import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextTheme {
  static TextTheme get textTheme {
    return TextTheme(
      // Headings
      displayLarge: GoogleFonts.nunito(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
      ),
      displayMedium: GoogleFonts.nunito(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
      ),
      displaySmall: GoogleFonts.nunito(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
      ),

      // Subheadings
      headlineMedium: GoogleFonts.nunito(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
      headlineSmall: GoogleFonts.nunito(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),

      // Regular text
      bodyLarge: GoogleFonts.openSans(
        fontSize: 16,
        color: AppColors.textPrimary,
      ),
      bodyMedium: GoogleFonts.openSans(
        fontSize: 14,
        color: AppColors.textPrimary,
      ),
      bodySmall: GoogleFonts.openSans(
        fontSize: 12,
        color: AppColors.textSecondary,
      ),

      // Scripture text (special serif font)
      labelLarge: GoogleFonts.merriweather(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        fontStyle: FontStyle.italic,
        color: AppColors.textPrimary,
      ),

      // Button text
      labelMedium: GoogleFonts.nunitoSans(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: AppColors.textLight,
      ),
    );
  }

  // Special style for Bible verses
  static TextStyle verseStyle = GoogleFonts.merriweather(
    fontSize: 18,
    height: 1.5,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );

  // Special style for verse references
  static TextStyle verseReferenceStyle = GoogleFonts.merriweather(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    fontStyle: FontStyle.italic,
    color: AppColors.secondary,
  );
}