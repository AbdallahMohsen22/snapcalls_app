// ignore_for_file: constant_identifier_names

import 'package:snapcalls_app/core/core.dart';
import 'package:flutter/material.dart';

enum LanguageType {
  ENGLISH,
  ARABIC,
}

const Locale ARABIC_LOCAL = Locale("ar");
const Locale ENGLISH_LOCAL = Locale("en");

extension LanguageTypeExtension on LanguageType {
  String getValue() {
    switch (this) {
      case LanguageType.ENGLISH:
        return LangConstants.english;
      case LanguageType.ARABIC:
        return LangConstants.arabic;
    }
  }
}
