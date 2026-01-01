import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/cubits/language_cubit/language_cubit.dart';
import 'package:snapcalls_app/cubits/language_cubit/language_state.dart';
import 'package:snapcalls_app/cubits/location_cubit/location_cubit.dart';
import 'package:snapcalls_app/cubits/contact_categories_cubit/contact_categories_cubit.dart';
import 'package:snapcalls_app/cubits/contacts_cubit/contacts_cubit.dart';
import 'package:snapcalls_app/cubits/users_cubit/users_cubit.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:snapcalls_app/cubits/notifications_cubit/notifications_cubit.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart';
import 'package:snapcalls_app/generated/l10n.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyApp extends StatefulWidget {
  const MyApp({required this.mainView, super.key});
  final Widget mainView;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      context.defaultSnackBar(
        title: message.notification?.title ?? "notification.title",
        description: message.notification?.body ?? "notification.body",
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(
        Dimensions.designDeviceWidth,
        Dimensions.designDeviceHeight,
      ),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (ctx, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => di<LocationCubit>()..getLocation()),
            BlocProvider(create: (_) => di<LanguageCubit>()),
            BlocProvider(create: (_) => di<ContactCategoriesCubit>()),
            BlocProvider(create: (_) => di<UsersCubit>()),
            BlocProvider(create: (_) => di<ContactsCubit>()),
            BlocProvider(create: (_) => di<CallsCubit>()),
            BlocProvider(
              create: (_) => di<NotificationsCubit>()..getUnreadCount(),
            ),
            BlocProvider(
              create: (_) => di<ScheduledCubit>()..getScheduledCalls(),
            ),
          ],
          child: BlocBuilder<LanguageCubit, LanguageState>(
            builder: (context, langState) {
              return MaterialApp(
                navigatorKey: navigatorKey,
                debugShowCheckedModeBanner: false,
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.lightTheme,
                themeMode: ThemeMode.light,
                locale: langState.locale,
                localizationsDelegates: const [
                  S.delegate,
                  CountryLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                supportedLocales: S.delegate.supportedLocales,
                title: UiConstants.appName,
                onGenerateRoute: AppRouters.routeGenerator,
                navigatorObservers: [RouteLogger()],
                home: child,
              );
            },
          ),
        );
      },
      child: widget.mainView,
    );
  }
}
