import 'package:flutter/material.dart';

enum AppThemeType { blue, pink, yellow }

class AppThemeData {
  final AppThemeType type;
  final Color primary;
  final Color secondary;
  final Color background;
  final LinearGradient appBarGradient;

  AppThemeData({
    required this.type,
    required this.primary,
    required this.secondary,
    required this.background,
    required this.appBarGradient,
  });

  static AppThemeData blue() {
    return AppThemeData(
      type: AppThemeType.blue,
      primary: const Color(0xFF6DB3E0),
      secondary: const Color(0xFF81C3D7),
      background: const Color(0xFFF0F8FF),
      appBarGradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF6DB3E0), Color(0xFF81C3D7)],
      ),
    );
  }

  static AppThemeData pink() {
    return AppThemeData(
      type: AppThemeType.pink,
      primary: const Color(0xFFF48FB1),
      secondary: const Color(0xFFF8BBD0),
      background: const Color(0xFFFCE4EC),
      appBarGradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFF48FB1), Color(0xFFF8BBD0)],
      ),
    );
  }

  static AppThemeData yellow() {
    return AppThemeData(
      type: AppThemeType.yellow,
      primary: const Color(0xFFA86F00),
      secondary: const Color(0xFFFFC83D),
      background: const Color(0xFFFFF9E8),
      appBarGradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFA86F00), Color(0xFFC9660A)],
      ),
    );
  }
}
