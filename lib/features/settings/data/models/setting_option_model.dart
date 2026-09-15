import 'package:flutter/material.dart';
import 'package:snapcalls_app/core/constants/cache_constants.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/helpers/cache_helper.dart';
import 'package:snapcalls_app/core/shared/widgets/language_selection_dialog.dart';
import 'package:snapcalls_app/features/auth/data/repositories/auth_repository.dart';

class SettingOption {
  const SettingOption({
    required this.title,
    required this.icon,
    required this.onTap,
    this.isDestructive = false,
  });

  final String title;
  final IconData icon;
  final VoidCallback onTap;
  final bool isDestructive;
}

List<SettingOption> getSettingsOptions(BuildContext context) => [
  // SettingOption(
  //   title: context.tr.personal_details,
  //   onTap: () {},
  // ), // Personal Data


  SettingOption(
    title: context.tr.account_settings,
    icon: Icons.person_outline_rounded,
    onTap: () => context.pushNamed(updateProfilePageRoute),
  ), // Account Settings


  SettingOption(
    title: context.tr.packages,
    icon: Icons.card_giftcard_rounded,
    onTap: () => context.pushNamed(packagesPageRoute),
  ), // Packages


  SettingOption(
    title: context.tr.privacy_policy, // Privacy Policy
    icon: Icons.privacy_tip_outlined,
    onTap: () => context.pushNamed(privacyPolicyPageRoute),
  ),


  SettingOption(
    title: context.tr.terms_and_conditions,
    icon: Icons.description_outlined,
    onTap: () => context.pushNamed(termsConditionsPageRoute),
  ), // Terms of Use


  SettingOption(
    title: context.tr.about_app, // About App
    icon: Icons.info_outline_rounded,
    onTap: () => context.pushNamed(aboutAppPageRoute),
  ),


  SettingOption(
    title: context
        .tr
        .technical_support, // Technical Support (Added based to link to the view)
    icon: Icons.support_agent_rounded,
    onTap: () => context.pushNamed(technicalSupportPageRoute),
  ),


  SettingOption(
    title: context.tr.notifications,
    icon: Icons.notifications_none_rounded,
    onTap: () => context.pushNamed(notificationsPageRoute),
  ), // Notifications


  // SettingOption(title: "التحديثات", onTap: () {}), // Updates


  SettingOption(
    title: context.tr.change_language,
    icon: Icons.language_rounded,
    onTap: () {
      showDialog(
        context: context,
        builder: (context) => const LanguageSelectionDialog(),
      );
    },
  ),


  SettingOption(
    title: context.tr.logout, // Logout
    icon: Icons.logout_rounded,
    isDestructive: true,
    onTap: () async {
      // Clear user data and token
      final authRepository = di<AuthRepository>();
      await authRepository.clearUserData();

      // Clear FCM token
      await CacheHelper.removeSecuredData(CacheConstants.fcmToken);

      // Clear remember me preference
      await CacheHelper.removeData(CacheConstants.rememberMe);

      // Navigate to login page
      if (context.mounted) {
        context.pushNamedAndRemoveUntil(
          loginPageRoute,
          predicate: (route) => false,
        );
      }
    },
  ),
];
