import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/features/home/ui/views/home_view.dart';
import 'package:snapcalls_app/features/calls/ui/views/calls_view.dart';
import 'package:snapcalls_app/features/scheduled/ui/views/scheduled_view.dart';
import 'package:snapcalls_app/features/groups/ui/views/groups_view.dart';
import 'package:snapcalls_app/features/settings/presentation/views/settings_view.dart';
import 'package:snapcalls_app/generated/assets.dart';
import 'package:snapcalls_app/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final tr = S.of(context);
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (shouldClose, value) async {
        shouldClose =
            await showDialog<bool>(
              context: context,
              builder: (context) => DefaultAlertDialog(
                title: tr.areYouSureYouWantToCloseTheApp,
                btn1: tr.yes,
                btn2: tr.no,
                onPressed1: () {
                  context.pop();
                  SystemNavigator.pop();
                },
                onPressed2: () => context.pop(),
              ),
            ) ??
            false;
      },
      child: Scaffold(
        body: Center(
          child: IndexedStack(
            index: _selectedIndex,
            children: const [
              HomeView(),
              CallsView(),
              ScheduledView(),
              GroupsView(),
              SettingsView(),
            ],
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          items: [
            BottomNavigationBarItem(
              icon: SvgPicture.asset(Assets.svgsInactiveHome),
              activeIcon: SvgPicture.asset(Assets.svgsActiveHome),
              label: context.tr.home, // Home
            ),
             BottomNavigationBarItem(
              icon: SvgPicture.asset(Assets.svgsInactiveCall),
              activeIcon: SvgPicture.asset(Assets.svgsActiveCall),
              label: context.tr.calls, // Calls
            ),
             BottomNavigationBarItem(
               icon: SvgPicture.asset(Assets.svgsInactiveScheduled),
              activeIcon: SvgPicture.asset(Assets.svgsActiveScheduled),
              label: context.tr.scheduling, // Scheduled
            ),
             BottomNavigationBarItem(
              icon: SvgPicture.asset(Assets.svgsGroups),
              activeIcon: SvgPicture.asset(Assets.svgsGroups,color: AppColors.primaryColor,),
              label: context.tr.groups, // Groups
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(Assets.svgsSettings),
              activeIcon: SvgPicture.asset(Assets.svgsSettings,color: AppColors.primaryColor,),
              label: context.tr.settings, // Settings
            ),
          ],
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
        ),
      ),
    );
  }
}
