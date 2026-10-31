import 'package:snapcalls_app/features/safety/data/safety_repository.dart';
import 'package:snapcalls_app/cubits/blocked_users_cubit/blocked_users_cubit.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/service/session_data.dart';
import 'package:snapcalls_app/features/auth/data/repositories/auth_repository.dart';
import 'package:snapcalls_app/cubits/language_cubit/language_cubit.dart';
import 'package:snapcalls_app/cubits/language_cubit/language_state.dart';
import 'package:snapcalls_app/cubits/location_cubit/location_cubit.dart';
import 'package:snapcalls_app/cubits/contact_categories_cubit/contact_categories_cubit.dart';
import 'package:snapcalls_app/cubits/contacts_cubit/contacts_cubit.dart';
import 'package:snapcalls_app/cubits/users_cubit/users_cubit.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_state.dart'
    as calls_state;
import 'package:snapcalls_app/cubits/notifications_cubit/notifications_cubit.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart';
import 'package:snapcalls_app/core/service/voip_token_service.dart';
import 'package:snapcalls_app/core/service/fcm_service.dart';
import 'package:snapcalls_app/core/services/callkit_service.dart';
import 'package:snapcalls_app/generated/l10n.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_callkit_incoming/entities/entities.dart';
import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:toastification/toastification.dart';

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
      // Incoming-call / call-end pushes get their own dedicated handling
      // (see FcmService._handleForegroundMessage and the CallsCubit
      // listener below) - a generic snackbar on top would just be noise.
      final action = message.data['action'];
      if (action == 'incoming_call' || action == 'call_end') return;

      // Uses navigatorKey.currentContext rather than this State's own
      // context: this State sits *above* the MaterialApp it builds, so its
      // own context has no Directionality ancestor and crashes any widget
      // (like the toast this calls into) that needs one.
      final ctx = navigatorKey.currentContext;
      if (ctx == null) return;
      ctx.defaultSnackBar(
        title: message.notification?.title ?? "notification.title",
        description: message.notification?.body ?? "notification.body",
      );
    });

    // iOS only: turns CallKit's native accept/decline (from a PushKit VoIP
    // push - see ios/Runner/AppDelegate.swift) into the same CallsCubit
    // calls the in-app Accept/Reject buttons use. This stream is what lets
    // an already-running Flutter engine react; when the app was fully
    // killed, iOS launches it fresh and this listener is set up in time to
    // catch the event that follows.
    FlutterCallkitIncoming.onEvent.listen((event) {
      if (event == null) return;
      final callsCubit = di<CallsCubit>();
      switch (event) {
        case CallEventActionCallAccept(:final callKitParams):
          final sessionId = CallKitService.sessionIdFromExtra(
            callKitParams.extra,
          );
          if (sessionId != null) {
            final extra = callKitParams.extra;
            callsCubit.answerFromNativeCall(
              sessionId,
              details: extra == null
                  ? null
                  : FcmService.sessionFromPushData(
                      Map<String, dynamic>.from(extra),
                    )?.session,
            );
          }
        case CallEventActionCallDecline(:final callKitParams):
          final sessionId = CallKitService.sessionIdFromExtra(
            callKitParams.extra,
          );
          if (sessionId != null) callsCubit.endCallSession(sessionId);
        case CallEventActionDidUpdateDevicePushTokenVoip():
          di<VoipTokenService>().updateVoipTokenOnServer();
        default:
          break;
      }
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
            // Location is no longer requested at launch: no screen in the
            // app shows it, and an unexplained permission prompt is an App
            // Review issue (Guideline 5.1.1).
            BlocProvider(create: (_) => di<LocationCubit>()),
            BlocProvider(
              create: (_) => BlockedUsersCubit(di<SafetyRepository>()),
            ),
            BlocProvider(create: (_) => di<LanguageCubit>()),
            BlocProvider(create: (_) => di<ContactCategoriesCubit>()),
            BlocProvider(create: (_) => di<UsersCubit>()),
            BlocProvider(create: (_) => di<ContactsCubit>()),
            BlocProvider(create: (_) => di<CallsCubit>()),
            // Per-user data is loaded by SessionData.reload when the main
            // screen opens, never here: at launch the user may be signed out
            // or about to switch accounts.
            BlocProvider(create: (_) => di<NotificationsCubit>()),
            BlocProvider(create: (_) => di<ScheduledCubit>()),
          ],
          child: BlocListener<CallsCubit, calls_state.CallsState>(
            // Single, app-wide place that reacts to CallsCubit - avoids the
            // duplicate/missing-navigation bugs that came from several
            // screens each wiring their own listener for the same events.
            listener: (context, state) {
              state.maybeWhen(
                startCallSuccess: (callSession) {
                  navigatorKey.currentState?.pushNamed(
                    videoCallPageRoute,
                    arguments: {
                      'callSession': callSession,
                      'isVideoCall': callSession.type == 'video',
                    },
                  );
                },
                startCallError: (message) {
                  final ctx = navigatorKey.currentContext;
                  if (ctx != null) {
                    ctx.showErrorSnackBar(message);
                  }
                },
                incomingCall: (callSession) {
                  navigatorKey.currentState?.pushNamed(
                    incomingCallPageRoute,
                    arguments: {'callSession': callSession},
                  );
                },
                answerCallSuccess: (callSession) {
                  // Removes any ringing screen still on the stack (or is a
                  // no-op if there wasn't one - e.g. answered natively via
                  // iOS CallKit while the app was killed, so nothing was
                  // ever pushed) before showing the connected call.
                  navigatorKey.currentState?.pushNamedAndRemoveUntil(
                    videoCallPageRoute,
                    ModalRoute.withName(bottomNavBarPageRoute),
                    arguments: {
                      'callSession': callSession,
                      'isVideoCall': callSession.type == 'video',
                    },
                  );
                },
                remoteCallEnded: (sessionId) {
                  CallKitService.endCall(sessionId);
                },
                orElse: () {},
              );
            },
            child: BlocConsumer<LanguageCubit, LanguageState>(
              // Server data (category names, notifications, plans, error
              // messages) is translated by the backend from Accept-Language,
              // so refetch it in the new language when the user switches.
              listenWhen: (previous, current) =>
                  previous.locale != current.locale,
              listener: (context, langState) {
                if (di<AuthRepository>().userNotifier.value == null) return;
                SessionData.reload(context);
              },
              builder: (context, langState) {
                // Required by toastification: every app toast
                // (defaultSnackBar / showErrorSnackBar) asserts without it.
                return ToastificationWrapper(
                  child: MaterialApp(
                    navigatorKey: navigatorKey,
                    debugShowCheckedModeBanner: false,
                    theme: AppTheme.darkTheme,
                    darkTheme: AppTheme.darkTheme,
                    themeMode: ThemeMode.dark,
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
                  ),
                );
              },
            ),
          ),
        );
      },
      child: widget.mainView,
    );
  }
}
