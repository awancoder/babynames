import 'package:flutter/foundation.dart';
import '../models/app_theme.dart';

class ThemeProvider extends ChangeNotifier {
  AppThemeType _themeType = AppThemeType.blue;

  AppThemeType get themeType => _themeType;

  AppThemeData get currentTheme {
    return switch (_themeType) {
      AppThemeType.blue => AppThemeData.blue(),
      AppThemeType.pink => AppThemeData.pink(),
      AppThemeType.yellow => AppThemeData.yellow(),
    };
  }

  void setTheme(AppThemeType themeType) {
    _themeType = themeType;
    notifyListeners();
  }

  void toggleTheme() {
    const types = AppThemeType.values;
    _themeType = types[(_themeType.index + 1) % types.length];
    notifyListeners();
  }
}
