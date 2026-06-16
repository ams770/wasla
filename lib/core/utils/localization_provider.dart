import 'package:flutter/material.dart';

class LocalizationProvider {
  static const String localizationFilesPath = "assets/translations";
  static const String ar = "ar";
  static const String en = "en";
  static const Locale arLocal = Locale("ar", "SA");
  static const Locale enLocal = Locale("en", "US");

  static List<Locale> get supportedLocales => [enLocal, arLocal];
}

enum LanguageType { arabic, english }

extension LanguageTypeExtention on LanguageType {
  String getValue() {
    switch (this) {
      case LanguageType.arabic:
        return LocalizationProvider.ar;
      case LanguageType.english:
        return LocalizationProvider.en;
    }
  }
}
