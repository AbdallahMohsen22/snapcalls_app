// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;
import 'package:snapcalls_app/core/dependency_injection/app_module.dart'
    as _i971;
import 'package:snapcalls_app/core/service/api_client.dart' as _i796;
import 'package:snapcalls_app/core/service/fcm_token_service.dart' as _i0;
import 'package:snapcalls_app/core/service/location_service.dart' as _i132;
import 'package:snapcalls_app/core/service/voip_token_service.dart' as _i815;
import 'package:snapcalls_app/cubits/about_us_cubit/about_us_cubit.dart'
    as _i92;
import 'package:snapcalls_app/cubits/agora_call_cubit/agora_call_cubit.dart'
    as _i120;
import 'package:snapcalls_app/cubits/auth/login_cubit/login_cubit.dart'
    as _i790;
import 'package:snapcalls_app/cubits/auth/register_cubit/register_cubit.dart'
    as _i599;
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart' as _i900;
import 'package:snapcalls_app/cubits/chat_cubit/chat_cubit.dart' as _i950;
import 'package:snapcalls_app/cubits/contact_categories_cubit/contact_categories_cubit.dart'
    as _i307;
import 'package:snapcalls_app/cubits/contacts_cubit/contacts_cubit.dart'
    as _i408;
import 'package:snapcalls_app/cubits/groups_cubit/groups_cubit.dart' as _i833;
import 'package:snapcalls_app/cubits/language_cubit/language_cubit.dart'
    as _i101;
import 'package:snapcalls_app/cubits/location_cubit/location_cubit.dart'
    as _i968;
import 'package:snapcalls_app/cubits/notifications_cubit/notifications_cubit.dart'
    as _i602;
import 'package:snapcalls_app/cubits/privacy_policy_cubit/privacy_policy_cubit.dart'
    as _i829;
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart'
    as _i332;
import 'package:snapcalls_app/cubits/subscriptions_cubit/subscriptions_cubit.dart'
    as _i557;
import 'package:snapcalls_app/cubits/technical_support_cubit/technical_support_cubit.dart'
    as _i930;
import 'package:snapcalls_app/cubits/terms_and_conditions_cubit/terms_and_conditions_cubit.dart'
    as _i1051;
import 'package:snapcalls_app/cubits/update_profile_cubit/update_profile_cubit.dart'
    as _i340;
import 'package:snapcalls_app/cubits/users_cubit/users_cubit.dart' as _i590;
import 'package:snapcalls_app/features/auth/data/repositories/auth_repository.dart'
    as _i975;
import 'package:snapcalls_app/features/calls/data/repositories/call_repository.dart'
    as _i914;
import 'package:snapcalls_app/features/chat/data/repositories/chat_repository.dart'
    as _i536;
import 'package:snapcalls_app/features/contacts/data/repos/contacts_repository.dart'
    as _i484;
import 'package:snapcalls_app/features/groups/data/repositories/groups_repository.dart'
    as _i86;
import 'package:snapcalls_app/features/home/data/repositories/users_repository.dart'
    as _i976;
import 'package:snapcalls_app/features/notifications/data/repositories/notifications_repository.dart'
    as _i955;
import 'package:snapcalls_app/features/safety/data/safety_repository.dart'
    as _i853;
import 'package:snapcalls_app/features/scheduled/data/repositories/scheduled_repository.dart'
    as _i681;
import 'package:snapcalls_app/features/settings/data/repos/settings_repository.dart'
    as _i245;
import 'package:snapcalls_app/features/subscriptions/data/repositories/subscriptions_repository.dart'
    as _i596;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    await gh.factoryAsync<_i361.Dio>(() => appModule.dio, preResolve: true);
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => appModule.prefs,
      preResolve: true,
    );
    gh.factory<_i101.LanguageCubit>(() => appModule.getLanguageCubit());
    gh.factory<_i790.LoginCubit>(() => appModule.getLoginCubit());
    gh.factory<_i599.RegisterCubit>(() => appModule.getRegisterCubit());
    gh.factory<_i332.ScheduledCubit>(() => appModule.getScheduledCubit());
    gh.factory<_i590.UsersCubit>(() => appModule.getUsersCubit());
    gh.factory<_i408.ContactsCubit>(() => appModule.getContactsCubit());
    gh.factory<_i833.GroupsCubit>(() => appModule.getGroupsCubit());
    gh.factory<_i557.SubscriptionsCubit>(
      () => appModule.getSubscriptionsCubit(),
    );
    gh.factory<_i120.AgoraCallCubit>(() => appModule.getAgoraCallCubit());
    gh.factory<_i602.NotificationsCubit>(
      () => appModule.getNotificationsCubit(),
    );
    gh.factory<_i930.TechnicalSupportCubit>(
      () => appModule.getTechnicalSupportCubit(),
    );
    gh.factory<_i1051.TermsAndConditionsCubit>(
      () => appModule.getTermsAndConditionsCubit(),
    );
    gh.factory<_i92.AboutUsCubit>(() => appModule.getAboutUsCubit());
    gh.factory<_i829.PrivacyPolicyCubit>(
      () => appModule.getPrivacyPolicyCubit(),
    );
    gh.factory<_i340.UpdateProfileCubit>(
      () => appModule.getUpdateProfileCubit(),
    );
    gh.lazySingleton<_i132.LocationService>(
      () => appModule.getLocationService(),
    );
    gh.lazySingleton<_i968.LocationCubit>(() => appModule.getLocationCubit());
    gh.lazySingleton<_i307.ContactCategoriesCubit>(
      () => appModule.getContactCategoriesCubit(),
    );
    gh.lazySingleton<_i900.CallsCubit>(() => appModule.getCallsCubit());
    gh.lazySingleton<_i796.ApiClient>(
      () => appModule.getApiClient(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i975.AuthRepository>(
      () => _i975.AuthRepository(gh<_i796.ApiClient>()),
    );
    gh.lazySingleton<_i681.ScheduledRepository>(
      () => appModule.getScheduledRepository(gh<_i796.ApiClient>()),
    );
    gh.lazySingleton<_i853.SafetyRepository>(
      () => appModule.getSafetyRepository(gh<_i796.ApiClient>()),
    );
    gh.lazySingleton<_i976.UsersRepository>(
      () => appModule.getUsersRepository(gh<_i796.ApiClient>()),
    );
    gh.lazySingleton<_i484.ContactsRepository>(
      () => appModule.getContactsRepository(gh<_i796.ApiClient>()),
    );
    gh.lazySingleton<_i914.CallRepository>(
      () => appModule.getCallRepository(gh<_i796.ApiClient>()),
    );
    gh.lazySingleton<_i86.GroupsRepository>(
      () => appModule.getGroupsRepository(gh<_i796.ApiClient>()),
    );
    gh.lazySingleton<_i596.SubscriptionsRepository>(
      () => appModule.getSubscriptionsRepository(gh<_i796.ApiClient>()),
    );
    gh.lazySingleton<_i955.NotificationsRepository>(
      () => appModule.getNotificationsRepository(gh<_i796.ApiClient>()),
    );
    gh.lazySingleton<_i245.SettingsRepository>(
      () => appModule.getSettingsRepository(gh<_i796.ApiClient>()),
    );
    gh.lazySingleton<_i536.ChatRepository>(
      () => appModule.getChatRepository(gh<_i796.ApiClient>()),
    );
    gh.lazySingleton<_i0.FcmTokenService>(
      () => _i0.FcmTokenService(gh<_i975.AuthRepository>()),
    );
    gh.lazySingleton<_i815.VoipTokenService>(
      () => _i815.VoipTokenService(gh<_i975.AuthRepository>()),
    );
    gh.factory<_i950.ChatCubit>(
      () => appModule.getChatCubit(gh<_i536.ChatRepository>()),
    );
    return this;
  }
}

class _$AppModule extends _i971.AppModule {}
