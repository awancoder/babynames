import 'package:flutter/material.dart';

/// Material Design 3 Typography Hierarchy
/// Using official Material 3 text styles from ColorScheme
class Material3TextStyles {
  /// Display styles - Large, prominent headings
  static TextStyle displayLarge(ColorScheme colorScheme) => TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w400,
        color: colorScheme.onSurface,
        height: 1.25,
      );

  static TextStyle displayMedium(ColorScheme colorScheme) => TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w400,
        color: colorScheme.onSurface,
        height: 1.3,
      );

  static TextStyle displaySmall(ColorScheme colorScheme) => TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w400,
        color: colorScheme.onSurface,
        height: 1.33,
      );

  /// Headline styles - Page titles
  static TextStyle headlineLarge(ColorScheme colorScheme) => TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        color: colorScheme.onSurface,
        height: 1.25,
      );

  static TextStyle headlineMedium(ColorScheme colorScheme) => TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: colorScheme.onSurface,
        height: 1.3,
      );

  static TextStyle headlineSmall(ColorScheme colorScheme) => TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: colorScheme.onSurface,
        height: 1.33,
      );

  /// Title styles - Section headings
  static TextStyle titleLarge(ColorScheme colorScheme) => TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: colorScheme.onSurface,
        height: 1.27,
      );

  static TextStyle titleMedium(ColorScheme colorScheme) => TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: colorScheme.onSurface,
        height: 1.5,
      );

  static TextStyle titleSmall(ColorScheme colorScheme) => TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: colorScheme.onSurface,
        height: 1.43,
      );

  /// Body styles - Main content text
  static TextStyle bodyLarge(ColorScheme colorScheme) => TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: colorScheme.onSurface,
        height: 1.5,
      );

  static TextStyle bodyMedium(ColorScheme colorScheme) => TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: colorScheme.onSurface,
        height: 1.43,
      );

  static TextStyle bodySmall(ColorScheme colorScheme) => TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: colorScheme.onSurface,
        height: 1.33,
      );

  /// Label styles - Buttons, chips, labels
  static TextStyle labelLarge(ColorScheme colorScheme) => TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: colorScheme.onSurface,
        height: 1.43,
        letterSpacing: 0.1,
      );

  static TextStyle labelMedium(ColorScheme colorScheme) => TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: colorScheme.onSurface,
        height: 1.33,
        letterSpacing: 0.5,
      );

  static TextStyle labelSmall(ColorScheme colorScheme) => TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: colorScheme.onSurface,
        height: 1.45,
        letterSpacing: 0.5,
      );
}
