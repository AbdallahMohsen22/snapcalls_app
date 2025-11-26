import 'package:snapcalls_app/core/dependency_injection/injector.config.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

final di = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() async {
  // Use Injectable-generated registrations only
  await di.init();
}
