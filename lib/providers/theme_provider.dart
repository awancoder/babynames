import 'package:flutter/foundation.dart';
import '../models/app_theme.dart';

class ThemeProvider extends ChangeNotifier {
  AppThemeType _themeType = AppThemeType.blue;

  AppThemeType get themeType => _themeType;

  AppThemeData get currentTheme {
    return _themeType == AppThemeType.blue
        ? AppThemeData.blue()
        : AppThemeData.pink();
  }

  void setTheme(AppThemeType themeType) {
    _themeType = themeType;
    notifyListeners();
  }

  void toggleTheme() {
    _themeType =
        _themeType == AppThemeType.blue ? AppThemeType.pink : AppThemeType.blue;
    notifyListeners();
  }
}
