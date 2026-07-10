import 'package:flutter/material.dart';

/// Design Tokens - Centralized spacing, typography, and styling
class DesignTokens {
  // ============ SPACING ============
  // Use 8pt grid system for consistency
  static const double spacing4 = 4.0;
  static const double spacing6 = 6.0;
  static const double spacing8 = 8.0;
  static const double spacing10 = 10.0;
  static const double spacing12 = 12.0;
  static const double spacing16 = 16.0;
  static const double spacing20 = 20.0;
  static const double spacing24 = 24.0;
  static const double spacing32 = 32.0;

  // Card spacing
  static const double cardPaddingSmall = 12.0;
  static const double cardPaddingMedium = 16.0;
  static const double cardPaddingLarge = 20.0;

  // List spacing
  static const double listItemVerticalPadding = 6.0;
  static const double listItemHorizontalPadding = 10.0;
  static const double listItemSpacing = 4.0; // Gap between items

  // ============ BORDER RADIUS ============
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;
  static const double radiusXL = 20.0;

  // ============ TYPOGRAPHY ============
  static const double fontXS = 11.0;
  static const double fontSM = 12.0;
  static const double fontMD = 14.0;
  static const double fontLG = 16.0;
  static const double fontXL = 18.0;
  static const double font2XL = 20.0;
  static const double font3XL = 24.0;
  static const double font4XL = 32.0;

  // Line height (for better readability)
  static const double lineHeightSmall = 1.3;
  static const double lineHeightMedium = 1.5;
  static const double lineHeightLarge = 1.8;

  // ============ ELEVATIONS & SHADOWS ============
  static const double elevationSmall = 2.0;
  static const double elevationMedium = 4.0;
  static const double elevationLarge = 8.0;

  // ============ TEXT STYLES ============
  static TextStyle titleLarge(Color color) {
    return TextStyle(
      fontSize: font3XL,
      fontWeight: FontWeight.bold,
      color: color,
      height: lineHeightSmall,
    );
  }

  static TextStyle titleMedium(Color color) {
    return TextStyle(
      fontSize: font2XL,
      fontWeight: FontWeight.bold,
      color: color,
      height: lineHeightSmall,
    );
  }

  static TextStyle titleSmall(Color color) {
    return TextStyle(
      fontSize: fontXL,
      fontWeight: FontWeight.w600,
      color: color,
      height: lineHeightSmall,
    );
  }

  static TextStyle bodyLarge(Color color) {
    return TextStyle(
      fontSize: fontLG,
      fontWeight: FontWeight.w500,
      color: color,
      height: lineHeightMedium,
    );
  }

  static TextStyle bodyMedium(Color color) {
    return TextStyle(
      fontSize: fontMD,
      fontWeight: FontWeight.w500,
      color: color,
      height: lineHeightMedium,
    );
  }

  static TextStyle bodySmall(Color color) {
    return TextStyle(
      fontSize: fontSM,
      fontWeight: FontWeight.w400,
      color: color,
      height: lineHeightMedium,
    );
  }

  static TextStyle labelMedium(Color color) {
    return TextStyle(
      fontSize: fontSM,
      fontWeight: FontWeight.w600,
      color: color,
      height: lineHeightSmall,
    );
  }

  static TextStyle labelSmall(Color color) {
    return TextStyle(
      fontSize: fontXS,
      fontWeight: FontWeight.w600,
      color: color,
      height: lineHeightSmall,
    );
  }

  static TextStyle captionSmall(Color color) {
    return TextStyle(
      fontSize: fontXS,
      fontWeight: FontWeight.w400,
      color: color,
      height: lineHeightSmall,
      fontStyle: FontStyle.italic,
    );
  }
}
