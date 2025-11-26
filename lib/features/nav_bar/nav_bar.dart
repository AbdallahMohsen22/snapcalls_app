import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/features/main/home/ui/views/home_view.dart';
import 'package:snapcalls_app/features/main/orders/ui/views/orders_view.dart';
import 'package:snapcalls_app/features/main/settings/presentation/views/settings_view.dart';
import 'package:snapcalls_app/features/main/store/ui/views/store_view.dart';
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
              OrdersView(),
              StoreView(),
              SettingsView(),
            ],
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          items: [
            BottomNavigationBarItem(
              icon: SvgPicture.asset(Assets.svgsInactiveHome),
              activeIcon: SvgPicture.asset(Assets.svgsActiveHome),
              label: tr.home,
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(Assets.svgsInactiveRequests),
              activeIcon: SvgPicture.asset(Assets.svgsActiveRequests),
              label: tr.requests,
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(Assets.svgsInactiveStore),
              activeIcon: SvgPicture.asset(Assets.svgsActiveStore),
              label: tr.store,
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(Assets.svgsInactiveSettings),
              activeIcon: SvgPicture.asset(Assets.svgsActiveSettings),
              label: tr.settings,
            ),
          ],
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
        ),
      ),
    );
  }
}
