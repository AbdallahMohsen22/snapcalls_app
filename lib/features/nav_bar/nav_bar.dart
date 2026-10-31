import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:snapcalls_app/core/helpers/cache_helper.dart';
import 'package:snapcalls_app/core/service/fcm_service.dart';
import 'package:snapcalls_app/core/service/session_data.dart';
import 'package:snapcalls_app/core/services/callkit_service.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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

  @override
  void initState() {
    super.initState();
    // The main screen opens after login, registration or a cold start:
    // drop anything cached from a previous session and load this user's
    // scheduled calls, contacts, users, categories and blocked users fresh.
    // Runs before the tabs' own initState, whose "load if empty" calls then
    // see the request already in flight.
    SessionData.reload(context);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _resumeCallAnsweredWhileClosed();
      await _askCallPermissionsOnce();
    });
  }

  /// The user answered on the native ringing screen while the app was
  /// closed: the plugin opened the app, so connect that call now.
  Future<void> _resumeCallAnsweredWhileClosed() async {
    final data = await CallKitService.takeAnsweredCall();
    if (data == null || !mounted) return;
    final sessionId = CallKitService.sessionIdFromExtra(data);
    if (sessionId == null) return;
    await context.read<CallsCubit>().answerFromNativeCall(
      sessionId,
      details: FcmService.sessionFromPushData(data)?.session,
    );
  }

  /// Android: notification + full-screen-call permission, so incoming calls
  /// ring as a real call screen when the app is closed. Asked once.
  Future<void> _askCallPermissionsOnce() async {
    const key = 'callkit_permissions_asked';
    if (await CacheHelper.getData(key) == true) return;
    await CallKitService.ensureAndroidCallPermissions();
    await CacheHelper.setData(key, true);
  }

  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;
    HapticFeedback.selectionClick();
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final tr = S.of(context);
    final items = [
      _NavItem(Assets.svgsInactiveHome, Assets.svgsActiveHome, context.tr.home),
      _NavItem(
        Assets.svgsInactiveCall,
        Assets.svgsActiveCall,
        context.tr.calls,
      ),
      _NavItem(
        Assets.svgsInactiveScheduled,
        Assets.svgsActiveScheduled,
        context.tr.scheduling,
      ),
      _NavItem(Assets.svgsGroups, Assets.svgsGroups, context.tr.groups),
      _NavItem(Assets.svgsSettings, Assets.svgsSettings, context.tr.settings),
    ];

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
        extendBody: true,
        body: GlowBackground(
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
        bottomNavigationBar: SafeArea(
          minimum: EdgeInsets.fromLTRB(12.w, 0, 12.w, 10.h),
          child: Container(
            height: 68.h,
            padding: EdgeInsets.symmetric(horizontal: 6.w),
            decoration: BoxDecoration(
              color: AppColors.surface.withValues(alpha: 0.96),
              borderRadius: BorderRadius.circular(24.r),
              border: Border.all(color: AppColors.cardBorder),
              boxShadow: [
                BoxShadow(
                  color: AppColors.backgroundDeep.withValues(alpha: 0.7),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              children: [
                for (var i = 0; i < items.length; i++)
                  Expanded(
                    child: _NavBarButton(
                      item: items[i],
                      selected: i == _selectedIndex,
                      onTap: () => _onItemTapped(i),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  const _NavItem(this.icon, this.activeIcon, this.label);

  final String icon;
  final String activeIcon;
  final String label;
}

class _NavBarButton extends StatelessWidget {
  const _NavBarButton({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final _NavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.accentCyan : AppColors.textMuted;
    return Semantics(
      selected: selected,
      button: true,
      label: item.label,
      child: InkResponse(
        onTap: onTap,
        radius: 36.r,
        highlightColor: Colors.transparent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOutCubic,
              padding: EdgeInsets.symmetric(
                horizontal: selected ? 16.w : 10.w,
                vertical: 6.h,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14.r),
                gradient: selected
                    ? LinearGradient(
                        colors: [
                          AppColors.accentCyan.withValues(alpha: 0.22),
                          AppColors.accentPurple.withValues(alpha: 0.22),
                        ],
                      )
                    : null,
              ),
              child: SvgPicture.asset(
                selected ? item.activeIcon : item.icon,
                height: 20.r,
                width: 20.r,
                colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
              ),
            ),
            SizedBox(height: 4.h),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 250),
              style: TextStyle(
                fontFamily: UiConstants.mainFontFamily,
                fontSize: 10.sp,
                color: color,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              ),
              child: Text(
                item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
