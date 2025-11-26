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
  SettingOption(title: context.tr.personal_details, onTap: () {}),
  SettingOption(title: context.tr.account_settings, onTap: () {}),

  SettingOption(
    title: context.tr.technical_support,
    onTap: () => context.pushNamed(technicalSupportPageRoute),
  ),
  SettingOption(
    title: context.tr.privacy_policy,
    onTap: () => context.pushNamed(privacyPolicyPageRoute),
  ),
  SettingOption(title: context.tr.terms_of_use, onTap: () {}),
  SettingOption(
    title: context.tr.about_app,
    onTap: () => context.pushNamed(aboutAppPageRoute),
  ),
  SettingOption(title: context.tr.alerts, onTap: () {}),
  SettingOption(title: context.tr.updates, onTap: () {}),
  SettingOption(
    title: context.tr.change_language,
    onTap: () {
      context.read<LanguageCubit>().toggleLanguage();
    },
  ),
  SettingOption(
    title: context.tr.logout,
    onTap: () {
      CacheHelper.removeData(CacheConstants.rememberMe);
      context.pushNamedAndRemoveUntil(
        loginPageRoute,
        predicate: (route) => false,
      );
    },
  ),
];
