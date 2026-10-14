import 'package:flutter/material.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/shared/widgets/language_selection_dialog.dart';
import 'package:snapcalls_app/features/safety/ui/delete_account_dialog.dart';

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
  /*SettingOption(
    title: context.tr.packages,
    icon: Icons.card_giftcard_rounded,
    onTap: () => context.pushNamed(packagesPageRoute),
  ),*/
  // Packages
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
    title: context.tr.blockedUsers,
    icon: Icons.block_rounded,
    onTap: () => context.pushNamed(blockedUsersPageRoute),
  ),

  SettingOption(
    title: context.tr.logout, // Logout
    icon: Icons.logout_rounded,
    isDestructive: true,
    onTap: () => signOutLocally(context, callServerLogout: true),
  ),

  // Required for apps with sign-up (App Store Guideline 5.1.1(v)).
  SettingOption(
    title: context.tr.deleteAccount,
    icon: Icons.delete_forever_rounded,
    isDestructive: true,
    onTap: () => showDeleteAccountDialog(context),
  ),
];
