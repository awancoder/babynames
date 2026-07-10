import 'dart:ui';
import 'package:flutter/material.dart';

enum AppLanguage { id, en }

class LanguageProvider extends ChangeNotifier {
  late AppLanguage _language;

  LanguageProvider() {
    _initializeLanguage();
  }

  AppLanguage get language => _language;

  void _initializeLanguage() {
    final systemLocale = PlatformDispatcher.instance.locale;
    _language = systemLocale.languageCode == 'id'
        ? AppLanguage.id
        : AppLanguage.en;
  }

  void setLanguage(AppLanguage language) {
    _language = language;
    notifyListeners();
  }

  void toggleLanguage() {
    _language = _language == AppLanguage.id ? AppLanguage.en : AppLanguage.id;
    notifyListeners();
  }
}
