import 'package:talker_flutter/talker_flutter.dart';

final logger = TalkerLogger();

late Talker talker;

// Singleton Talker Instance
void initTalker() {
  talker = TalkerFlutter.init(
    logger: logger,
  );
}

// Logging Utility Functions

/// Debug log
void logD(message) {
  talker.debug(message);
}

/// Info log
void logI(message) {
  talker.info(message);
}

/// Warning log
void logW(message) {
  talker.warning(message);
}

/// Error log
void logE(message, {error, StackTrace? stackTrace}) {
  talker.error(message,error, stackTrace);
}

/// Fatal error log
void logFatal(message, {error, StackTrace? stackTrace}) {
  talker.critical(message, error, stackTrace);
}

/// Route log
void logRoute(message) {
  talker.logCustom(TalkerLog(message, key: TalkerLogType.route.key));
}

/// Custom log
void logCustom(message, {String? title} ) {
  talker.logCustom(TalkerLog(message, title: title, logLevel: LogLevel.debug));
}
