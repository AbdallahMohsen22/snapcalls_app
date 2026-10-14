import 'package:snapcalls_app/core/service/api_client.dart';
import 'package:snapcalls_app/features/safety/data/safety_repository.dart';
import 'package:snapcalls_app/core/service/dio_factory.dart';
import 'package:snapcalls_app/core/service/location_service.dart';
import 'package:snapcalls_app/cubits/language_cubit/language_cubit.dart';
import 'package:snapcalls_app/cubits/location_cubit/location_cubit.dart';
import 'package:snapcalls_app/cubits/contact_categories_cubit/contact_categories_cubit.dart';
import 'package:snapcalls_app/cubits/auth/login_cubit/login_cubit.dart';
import 'package:snapcalls_app/cubits/auth/register_cubit/register_cubit.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart';
import 'package:snapcalls_app/cubits/users_cubit/users_cubit.dart';
import 'package:snapcalls_app/cubits/contacts_cubit/contacts_cubit.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:snapcalls_app/cubits/groups_cubit/groups_cubit.dart';
import 'package:snapcalls_app/cubits/subscriptions_cubit/subscriptions_cubit.dart';
import 'package:snapcalls_app/cubits/agora_call_cubit/agora_call_cubit.dart';
import 'package:snapcalls_app/features/contacts/data/repos/contacts_repository.dart';
import 'package:snapcalls_app/features/home/data/repositories/users_repository.dart';
import 'package:snapcalls_app/features/scheduled/data/repositories/scheduled_repository.dart';
import 'package:snapcalls_app/features/calls/data/repositories/call_repository.dart';
import 'package:snapcalls_app/features/groups/data/repositories/groups_repository.dart';
import 'package:snapcalls_app/features/subscriptions/data/repositories/subscriptions_repository.dart';
import 'package:snapcalls_app/features/notifications/data/repositories/notifications_repository.dart';
import 'package:snapcalls_app/features/settings/data/repos/settings_repository.dart';
import 'package:snapcalls_app/cubits/notifications_cubit/notifications_cubit.dart';
import 'package:snapcalls_app/cubits/technical_support_cubit/technical_support_cubit.dart';
import 'package:snapcalls_app/cubits/terms_and_conditions_cubit/terms_and_conditions_cubit.dart';
import 'package:snapcalls_app/cubits/about_us_cubit/about_us_cubit.dart';
import 'package:snapcalls_app/cubits/privacy_policy_cubit/privacy_policy_cubit.dart';
import 'package:snapcalls_app/cubits/update_profile_cubit/update_profile_cubit.dart';
import 'package:snapcalls_app/features/chat/data/repositories/chat_repository.dart';
import 'package:snapcalls_app/cubits/chat_cubit/chat_cubit.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@module
abstract class AppModule {
  /// Cubits -> useCases -> Repos -> Services

  /// <!------ Location Service ------->
  @lazySingleton
  LocationService getLocationService() => LocationService();

  @lazySingleton
  LocationCubit getLocationCubit() => LocationCubit();

  /// <!------ Language Cubit ------->
  LanguageCubit getLanguageCubit() => LanguageCubit();

  /// <!------ Contact Categories Cubit ------->
  @lazySingleton
  ContactCategoriesCubit getContactCategoriesCubit() =>
      ContactCategoriesCubit();

  /// <!------ Auth Cubits ------->
  LoginCubit getLoginCubit() => LoginCubit();

  RegisterCubit getRegisterCubit() => RegisterCubit();

  /// <!------ Scheduled Cubit ------->
  ScheduledCubit getScheduledCubit() => ScheduledCubit();

  @lazySingleton
  ScheduledRepository getScheduledRepository(ApiClient apiClient) =>
      ScheduledRepository(apiClient);

  /// <!------ Safety (account deletion, reports, blocking) ------->
  @lazySingleton
  SafetyRepository getSafetyRepository(ApiClient apiClient) =>
      SafetyRepository(apiClient);

  /// <!------ Users Cubit ------->
  UsersCubit getUsersCubit() => UsersCubit();

  @lazySingleton
  UsersRepository getUsersRepository(ApiClient apiClient) =>
      UsersRepository(apiClient);

  /// <!------ Contacts Cubit ------->
  ContactsCubit getContactsCubit() => ContactsCubit();

  @lazySingleton
  ContactsRepository getContactsRepository(ApiClient apiClient) =>
      ContactsRepository(apiClient);

  /// <!------ Calls Cubit ------->
  // Singleton: the FCM service (no BuildContext available) needs to reach
  // the exact same instance the app-root listener/UI reads from in order to
  // surface incoming-call pushes regardless of which screen is on top.
  @lazySingleton
  CallsCubit getCallsCubit() => CallsCubit();

  @lazySingleton
  CallRepository getCallRepository(ApiClient apiClient) =>
      CallRepository(apiClient);

  /// <!------ Groups Cubit ------->
  GroupsCubit getGroupsCubit() => GroupsCubit();

  @lazySingleton
  GroupsRepository getGroupsRepository(ApiClient apiClient) =>
      GroupsRepository(apiClient);

  /// <!------ Subscriptions Cubit ------->
  SubscriptionsCubit getSubscriptionsCubit() => SubscriptionsCubit();

  @lazySingleton
  SubscriptionsRepository getSubscriptionsRepository(ApiClient apiClient) =>
      SubscriptionsRepository(apiClient);

  /// <!------ Agora Call Cubit ------->
  AgoraCallCubit getAgoraCallCubit() => AgoraCallCubit();

  /// <!------ Notifications Cubit ------->
  NotificationsCubit getNotificationsCubit() => NotificationsCubit();

  @lazySingleton
  NotificationsRepository getNotificationsRepository(ApiClient apiClient) =>
      NotificationsRepository(apiClient);

  /// <!------ Settings Repository ------->
  @lazySingleton
  SettingsRepository getSettingsRepository(ApiClient apiClient) =>
      SettingsRepository(apiClient);

  /// <!------ Technical Support Cubit ------->
  TechnicalSupportCubit getTechnicalSupportCubit() => TechnicalSupportCubit();

  /// <!------ Terms And Conditions Cubit ------->
  TermsAndConditionsCubit getTermsAndConditionsCubit() =>
      TermsAndConditionsCubit();

  /// <!------ About Us Cubit ------->
  AboutUsCubit getAboutUsCubit() => AboutUsCubit();

  /// <!------ Privacy Policy Cubit ------->
  PrivacyPolicyCubit getPrivacyPolicyCubit() => PrivacyPolicyCubit();

  /// <!------ Update Profile Cubit ------->
  UpdateProfileCubit getUpdateProfileCubit() => UpdateProfileCubit();

  /// <!------ Chat Cubit ------->
  ChatCubit getChatCubit(ChatRepository chatRepository) =>
      ChatCubit(chatRepository);

  @lazySingleton
  ChatRepository getChatRepository(ApiClient apiClient) =>
      ChatRepository(apiClient);

  /// <!------ API CLIENT ------->
  @preResolve
  Future<Dio> get dio async => DioFactory.initializeDio();

  @lazySingleton
  ApiClient getApiClient(Dio dio) => ApiClient(dio);

  /// <!------ EXTERNAL ------->
  @preResolve
  Future<SharedPreferences> get prefs async => SharedPreferences.getInstance();
}
