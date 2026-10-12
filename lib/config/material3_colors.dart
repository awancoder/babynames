import 'package:flutter/material.dart';
import '../models/app_theme.dart';

/// Material Design 3 Color Palettes for Baby Names App
class Material3Colors {
  // ============ BLUE THEME (Light Blue - Cute) ============
  static const Color blueSeed = Color(0xFF4FA8E0);

  static ColorScheme blueLightColorScheme = ColorScheme.fromSeed(
    seedColor: blueSeed,
    brightness: Brightness.light,
  );

  // ============ PINK THEME (Light Pink - Cute) ============
  static const Color pinkSeed = Color(0xFFFF8FB3);

  static ColorScheme pinkLightColorScheme = ColorScheme.fromSeed(
    seedColor: pinkSeed,
    brightness: Brightness.light,
  );

  // ============ YELLOW THEME (dari palet ikon aplikasi) ============
  // Palet ikon: krem #FCF4DD, kuning emas #FDD266/#FFC83D, amber #F5A623,
  // biru buku #4E96DE, hati #FF6B81, cokelat rambut #A0613F.
  //
  // Kuning terang murni tidak terbaca sebagai warna teks/ikon di atas krem
  // (banyak widget memakai `primary` sebagai foreground), jadi `primary`
  // dibuat kuning tua madu dengan kontras cukup terhadap putih, sedangkan
  // kuning emas ikon dipakai di container & permukaan.
  static const Color yellowSeed = Color(0xFFFFC83D);

  static ColorScheme yellowLightColorScheme =
      ColorScheme.fromSeed(
        seedColor: yellowSeed,
        brightness: Brightness.light,
      ).copyWith(
        primary: const Color(0xFFA86F00),
        onPrimary: Colors.white,
        primaryContainer: const Color(0xFFFFE08A),
        onPrimaryContainer: const Color(0xFF3D2A00),
        secondary: const Color(0xFF8A6A1F),
        secondaryContainer: const Color(0xFFFFEBB0),
        onSecondaryContainer: const Color(0xFF3A2C05),
        tertiary: const Color(0xFFC9660A),
        onTertiary: Colors.white,
        tertiaryContainer: const Color(0xFFFFDCBC),
        onTertiaryContainer: const Color(0xFF3B1D00),
        error: const Color(0xFFE5546B),
        surface: const Color(0xFFFFF9E8),
        onSurface: const Color(0xFF2E2410),
      );

  // ============ CUSTOM COLORS FOR BABY APP ============
  // Success/Positive actions
  static const Color successGreen = Color(0xFF4CAF50);
  static const Color warningAmber = Color(0xFFFFC107);
  static const Color errorRed = Color(0xFFEF5350);

  // Neutral colors
  static const Color textPrimary = Color(0xFF1F1F1F);
  static const Color textSecondary = Color(0xFF616161);
  static const Color textTertiary = Color(0xFF9E9E9E);
  static const Color dividerColor = Color(0xFFE0E0E0);
}

/// Material 3 Theme Data Builder.
///
/// Both themes share one shape/component language (pill buttons, big soft
/// radii, floating nav bar) — only the seed color differs. Every gradient or
/// decoration elsewhere in the app is built from `colorScheme.primary` /
/// `.tertiary` (auto-derived from the seed), never from fixed hex values, so
/// it always follows whichever theme is active.
class Material3ThemeBuilder {
  static ThemeData buildBlueTheme() =>
      _buildTheme(Material3Colors.blueLightColorScheme);

  static ThemeData buildPinkTheme() =>
      _buildTheme(Material3Colors.pinkLightColorScheme);

  static ThemeData buildYellowTheme() =>
      _buildTheme(Material3Colors.yellowLightColorScheme);

  static ThemeData forType(AppThemeType type) => switch (type) {
    AppThemeType.blue => buildBlueTheme(),
    AppThemeType.pink => buildPinkTheme(),
    AppThemeType.yellow => buildYellowTheme(),
  };

  static ThemeData _buildTheme(ColorScheme colorScheme) {
    return ThemeData(
      colorScheme: colorScheme,
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: colorScheme.surface,

      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: colorScheme.onPrimary,
          fontSize: 22,
          fontWeight: FontWeight.w800,
        ),
      ),

      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        color: colorScheme.surface,
      ),

      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        shape: const StadiumBorder(),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          textStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
          shape: const StadiumBorder(),
        ),
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colorScheme.primaryContainer,
          foregroundColor: colorScheme.onPrimaryContainer,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          textStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
          shape: const StadiumBorder(),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colorScheme.primary,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          textStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
          side: BorderSide(color: colorScheme.primary, width: 1.5),
          shape: const StadiumBorder(),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colorScheme.primary,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
          shape: const StadiumBorder(),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surfaceContainerHighest,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
        labelStyle: TextStyle(color: colorScheme.onSurfaceVariant),
        hintStyle: TextStyle(color: colorScheme.onSurfaceVariant),
        prefixIconColor: colorScheme.primary,
        suffixIconColor: colorScheme.onSurfaceVariant,
      ),

      chipTheme: ChipThemeData(
        backgroundColor: colorScheme.surfaceContainerHighest,
        selectedColor: colorScheme.primary,
        labelStyle: TextStyle(
          color: colorScheme.onSurface,
          fontWeight: FontWeight.w700,
        ),
        side: BorderSide.none,
        shape: const StadiumBorder(),
      ),

      // Standard Material 3 bottom navigation bar: surface-tinted
      // container with a secondaryContainer pill behind the selected icon.
      // Everything else (icon/label colors per state, height, label
      // behavior) is left at Flutter's M3 defaults.
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colorScheme.surfaceContainer,
        indicatorColor: colorScheme.secondaryContainer,
        elevation: 3,
        height: 64,
        labelTextStyle: WidgetStateProperty.all(
          const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
        ),
        iconTheme: WidgetStateProperty.all(const IconThemeData(size: 22)),
      ),

      dividerTheme: DividerThemeData(
        color: colorScheme.outlineVariant,
        thickness: 1,
        space: 16,
      ),
    );
  }
}
