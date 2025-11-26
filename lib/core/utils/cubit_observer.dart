import 'package:talker_bloc_logger/talker_bloc_logger.dart';

/* class AppCubitObserver extends BlocObserver {
  @override
  void onCreate(BlocBase bloc) {
    super.onCreate(bloc);
    logCubit('onCreate -- ${bloc.runtimeType}', TalkerLogType.blocCreate.key);
  }

  @override
  void onChange(BlocBase bloc, Change change) {
    super.onChange(bloc, change);
    logCubit('onChange -- ${bloc.runtimeType}, $change', TalkerLogType.blocEvent.key);
  }

  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {
    logFatal('fatalLog: onError -- ${bloc.runtimeType}',
        error: error, stackTrace: stackTrace);
    super.onError(bloc, error, stackTrace);
  }

  @override
  void onClose(BlocBase bloc) {
    super.onClose(bloc);
    logI('onClose -- ${bloc.runtimeType}');
  }
} */

final appCubitObserver = TalkerBlocObserver(
    settings: const TalkerBlocLoggerSettings(
      printEventFullData: false,
      printChanges: true,
      printClosings: true,
      printCreations: true,
    ),
  );
