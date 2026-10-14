import 'package:snapcalls_app/features/safety/ui/blocked_users_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart';
import 'package:snapcalls_app/cubits/groups_cubit/groups_cubit.dart';
import 'package:snapcalls_app/features/auth/login/presentation/views/login_view.dart';
import 'package:snapcalls_app/features/auth/otp_verification/presentation/views/otp_verification.dart';
import 'package:snapcalls_app/features/auth/register/presentation/views/register_view.dart';
import 'package:snapcalls_app/features/booking/ui/views/first_booking_view.dart';
import 'package:snapcalls_app/features/booking/ui/views/second_step_booking_view.dart';
import 'package:snapcalls_app/features/booking/ui/views/third_step_booking_view.dart';
import 'package:snapcalls_app/features/emergency/ui/views/emergency_view.dart';
import 'package:snapcalls_app/features/contacts/data/models/get_all_contacts_response_model.dart';
import 'package:snapcalls_app/features/contacts/ui/views/add_contact_view.dart';
import 'package:snapcalls_app/features/contacts/ui/views/contact_details_view.dart';
import 'package:snapcalls_app/features/contacts/ui/views/user_profile_view.dart';
import 'package:snapcalls_app/features/contacts/ui/views/merge_contact_view.dart';
import 'package:snapcalls_app/features/chat/ui/views/chat_view.dart';
import 'package:snapcalls_app/features/calls/ui/views/calls_view.dart';
import 'package:snapcalls_app/features/calls/ui/views/active_call_view.dart';
import 'package:snapcalls_app/features/scheduled/ui/views/schedule_call_view.dart';
import 'package:snapcalls_app/features/scheduled/ui/views/scheduled_view.dart';
import 'package:snapcalls_app/features/scheduled/ui/views/all_scheduled_calls_view.dart';
import 'package:snapcalls_app/features/home/ui/views/all_users_view.dart';
import 'package:snapcalls_app/features/groups/ui/views/groups_view.dart';
import 'package:snapcalls_app/features/settings/presentation/views/about_app_view.dart';
import 'package:snapcalls_app/features/settings/presentation/views/privacy_policy_view.dart';
import 'package:snapcalls_app/features/settings/presentation/views/technical_support_view.dart';
import 'package:snapcalls_app/features/nav_bar/nav_bar.dart';
import 'package:snapcalls_app/features/onboarding/presentation/views/onboarding_view.dart';
import 'package:snapcalls_app/features/calls/ui/views/video_call_view.dart';
import 'package:snapcalls_app/features/calls/ui/views/incoming_call_view.dart';
import 'package:snapcalls_app/features/groups/ui/views/group_call_view.dart';
import 'package:snapcalls_app/features/scheduled/ui/views/scheduled_call_details_view.dart';
import 'package:snapcalls_app/features/calls/ui/views/call_details_view.dart';
import 'package:snapcalls_app/features/calls/data/models/call_session_response_model.dart';
import 'package:snapcalls_app/features/groups/data/models/start_group_call_response_model.dart';
import 'package:snapcalls_app/features/settings/presentation/views/terms_and_conditions_view.dart';
import 'package:snapcalls_app/features/settings/presentation/views/update_profile_view.dart';
import 'package:snapcalls_app/features/subscriptions/ui/views/packages_view.dart';
import 'package:snapcalls_app/features/notifications/ui/views/notifications_view.dart';
import 'package:snapcalls_app/cubits/technical_support_cubit/technical_support_cubit.dart';
import 'package:snapcalls_app/cubits/terms_and_conditions_cubit/terms_and_conditions_cubit.dart';
import 'package:snapcalls_app/cubits/about_us_cubit/about_us_cubit.dart';
import 'package:snapcalls_app/cubits/privacy_policy_cubit/privacy_policy_cubit.dart';
import 'package:snapcalls_app/cubits/update_profile_cubit/update_profile_cubit.dart';
import 'package:snapcalls_app/cubits/chat_cubit/chat_cubit.dart';
import 'package:universal_platform/universal_platform.dart';

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class AppRouters {
  static Route? routeGenerator(RouteSettings settings) {
    final isIOS = UniversalPlatform.isIOS;
    // final uri = Uri.parse(settings.name!);
    // String productId = "0";

    // if (uri.pathSegments.length == 2 && uri.pathSegments[0] == 'product') {
    //   productId = uri.pathSegments[1];
    // }
    // if (productPageRoute + productId == settings.name) {
    //   navigatorKey.currentState!.context.pushNamed(unitDetailsPageRoute,
    //       arguments: UnitDetailsArgs(
    //           unitDetails: UnitDetailsEntity(id: int.parse(productId))));
    //   logI('Deep link received for product ID: $productId');
    // }
    switch (settings.name) {
      case onBoardingRoute:
        return _buildRoute(const OnboardingView(), isIOS, settings);

      case loginPageRoute:
        return _buildRoute(const LoginView(), isIOS, settings);

      case registerPageRoute:
        return _buildRoute(const RegisterView(), isIOS, settings);

      case updateProfilePageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<UpdateProfileCubit>(),
            child: const UpdateProfileView(),
          ),
          isIOS,
          settings,
        );

      case otpPageRoute:
        return _buildRoute(const OtpVerification(), isIOS, settings);

      case bottomNavBarPageRoute:
        return _buildRoute(const NavBar(), isIOS, settings);

      case firstBookingPageRoute:
        return _buildRoute(const FirstStepBookingView(), isIOS, settings);
      case secondBookingPageRoute:
        return _buildRoute(const SecondStepBookingView(), isIOS, settings);
      case thirdBookingPageRoute:
        return _buildRoute(const ThirdStepBookingView(), isIOS, settings);
      case technicalSupportPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) =>
                di<TechnicalSupportCubit>()..getTechnicalSupport(),
            child: const TechnicalSupportView(),
          ),
          isIOS,
          settings,
        );
      case privacyPolicyPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<PrivacyPolicyCubit>()..getPrivacyPolicy(),
            child: const PrivacyPolicyView(),
          ),
          isIOS,
          settings,
        );

      case termsConditionsPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) =>
                di<TermsAndConditionsCubit>()..getTermsAndConditions(),
            child: const TermsAndConditionsView(),
          ),
          isIOS,
          settings,
        );
      case blockedUsersPageRoute:
        return _buildRoute(const BlockedUsersView(), isIOS, settings);

      case aboutAppPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<AboutUsCubit>()..getAboutUs(),
            child: const AboutAppView(),
          ),
          isIOS,
          settings,
        );

      case emergencyPageRoute:
        return _buildRoute(const EmergencyView(), isIOS, settings);

      case addContactPageRoute:
        return _buildRoute(const AddContactView(), isIOS, settings);

      case mergeContactPageRoute:
        return _buildRoute(const MergeContactView(), isIOS, settings);

      case scheduledPageRoute:
        return _buildRoute(const ScheduledView(), isIOS, settings);

      case allScheduledCallsPageRoute:
        return _buildRoute(const AllScheduledCallsView(), isIOS, settings);

      case allUsersPageRoute:
        return _buildRoute(const AllUsersView(), isIOS, settings);

      case scheduleCallPageRoute:
        final args = settings.arguments as Map<String, dynamic>;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<ScheduledCubit>(),
            child: ScheduleCallView(
              receiverId: args['receiverId'] as int,
              receiverName: args['receiverName'] as String?,
              receiverAvatarUrl: args['receiverAvatarUrl'] as String?,
              initialType: args['initialType'] as String? ?? 'audio',
            ),
          ),
          isIOS,
          settings,
        );

      case scheduledCallDetailsPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<ScheduledCubit>(),
            child: const ScheduledCallDetailsView(),
          ),
          isIOS,
          settings,
        );

      case callDetailsPageRoute:
        final call = settings.arguments as CallSessionResponseModel;
        return _buildRoute(CallDetailsView(call: call), isIOS, settings);

      case callsPageRoute:
        return _buildRoute(const CallsView(), isIOS, settings);

      case activeCallPageRoute:
        return _buildRoute(const ActiveCallView(), isIOS, settings);

      case videoCallPageRoute:
        final args = settings.arguments as Map<String, dynamic>;
        final callSession = args['callSession'] as CallSessionResponseModel;
        final isVideoCall = args['isVideoCall'] as bool? ?? true;
        return _buildRoute(
          VideoCallView(callSession: callSession, isVideoCall: isVideoCall),
          isIOS,
          settings,
        );

      case incomingCallPageRoute:
        final incomingArgs = settings.arguments as Map<String, dynamic>;
        final incomingSession =
            incomingArgs['callSession'] as CallSessionResponseModel;
        return _buildRoute(
          IncomingCallView(callSession: incomingSession),
          isIOS,
          settings,
        );

      case groupCallPageRoute:
        final args = settings.arguments as Map<String, dynamic>;
        final callResponse =
            args['callResponse'] as StartGroupCallResponseModel;
        final groupsCubit = args['cubit'] as GroupsCubit;
        return _buildRoute(
          BlocProvider.value(
            value: groupsCubit,
            child: GroupCallView(callResponse: callResponse),
          ),
          isIOS,
          settings,
        );

      case groupsPageRoute:
        return _buildRoute(const GroupsView(), isIOS, settings);

      case userProfilePageRoute:
        return _buildRoute(const UserProfileView(), isIOS, settings);

      case contactDetailsPageRoute:
        final contact = settings.arguments as ContactModel;
        return _buildRoute(
          ContactDetailsView(contact: contact),
          isIOS,
          settings,
        );

      case chatPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<ChatCubit>(),
            child: const ChatView(),
          ),
          isIOS,
          settings,
        );

      case packagesPageRoute:
        return _buildRoute(const PackagesView(), isIOS, settings);

      case notificationsPageRoute:
        return _buildRoute(const NotificationsView(), isIOS, settings);

      default:
        return null;
    }
  }

  static Route<dynamic> _buildRoute(
    Widget widget,
    bool isIOS,
    RouteSettings settings,
  ) {
    return isIOS
        ? CupertinoPageRoute(
            builder: (BuildContext context) => widget,
            settings: settings,
          )
        : MaterialPageRoute(
            builder: (BuildContext context) => widget,
            settings: settings,
          );
  }
}
