import 'package:snapcalls_app/core/constants/cache_constants.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/helpers/cache_helper.dart';
import 'package:snapcalls_app/cubits/language_cubit/language_cubit.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingOption {
  const SettingOption({required this.title, required this.onTap});

  final String title;
  final VoidCallback onTap;
}

List<SettingOption> getSettingsOptions(BuildContext context) => [
  SettingOption(title: "البيانات الشخصية", onTap: () {}), // Personal Data
  SettingOption(title: "اعدادات الحساب", onTap: () {}), // Account Settings
  SettingOption(title: "الباقات", onTap: () {}), // Packages
  SettingOption(
    title: "سياسة الخصوصية", // Privacy Policy
    onTap: () => context.pushNamed(privacyPolicyPageRoute),
  ),
  SettingOption(title: "شروط الاستخدام", onTap: () {}), // Terms of Use
  SettingOption(
    title: "عن التطبيق", // About App
    onTap: () => context.pushNamed(aboutAppPageRoute),
  ),
  SettingOption(
    title: "الدعم الفني", // Technical Support (Added based to link to the view)
    onTap: () => context.pushNamed(technicalSupportPageRoute),
  ),
  SettingOption(title: "التنبيهات", onTap: () {}), // Notifications
  SettingOption(title: "التحديثات", onTap: () {}), // Updates
  SettingOption(
    title: "تسجيل الخروج", // Logout
    onTap: () {
      CacheHelper.removeData(CacheConstants.rememberMe);
      context.pushNamedAndRemoveUntil(
        loginPageRoute,
        predicate: (route) => false,
      );
    },
  ),
];
