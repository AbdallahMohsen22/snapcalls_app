import 'package:snapcalls_app/core/dependency_injection/injector.config.dart';
import 'package:snapcalls_app/core/service/location_service.dart';
import 'package:snapcalls_app/cubits/language_cubit/language_cubit.dart';
import 'package:snapcalls_app/cubits/location_cubit/location_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

final di = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() async {
  // Initialize generated registrations (currently a no-op but kept for future use)
  di.init();

  // Manual registrations for runtime-critical dependencies
  //
  // Services
  if (!di.isRegistered<LocationService>()) {
    di.registerLazySingleton<LocationService>(() => LocationService());
  }

  // Cubits: use factories so BlocProvider owns their lifecycle
  if (!di.isRegistered<LocationCubit>()) {
    di.registerFactory<LocationCubit>(() => LocationCubit());
  }

  if (!di.isRegistered<LanguageCubit>()) {
    di.registerFactory<LanguageCubit>(() => LanguageCubit());
  }
}
