import 'package:snapcalls_app/generated/l10n.dart';
import 'package:flutter/material.dart';

extension LocalizationExtension on BuildContext {
  S get tr => S.of(this);
  bool get isArabic => Localizations.localeOf(this).languageCode == 'ar';
}

extension HomeTabsTranslationExtension on BuildContext {
  String translateHomeTabs(S loc, String key) {
    switch (key) {
      case "all":
        return loc.all;
      case "spare_parts":
        return loc.spare_parts;
      case "maintenance_services":
        return loc.maintenance_services;
      case "emergency_services":
        return loc.emergency_services;
      case "tires_wheels":
        return loc.tires_wheels;
      case "technician_services":
        return loc.technician_services;
      case "on_site_service":
        return loc.on_site_service;
      default:
        return key;
    }
  }
}
