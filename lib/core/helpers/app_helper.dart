import 'package:snapcalls_app/core/service/voip_token_service.dart';
import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:snapcalls_app/core/constants/cache_constants.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/extensions/date_extensions.dart';
import 'package:snapcalls_app/core/helpers/cache_helper.dart';
import 'package:snapcalls_app/core/service/fcm_token_service.dart';
import 'package:snapcalls_app/core/utils/logger.dart';
import 'package:snapcalls_app/features/nav_bar/nav_bar.dart';
import 'package:snapcalls_app/features/onboarding/presentation/views/onboarding_view.dart';

String shortCurrencyFormat(
  String currencyCode,
  String symbol,
  String? locale,
  num amount,
) {
  final shortFormat = NumberFormat.currency(
    locale: locale,
    name: currencyCode,
  ).format(amount);
  return shortFormat;
}

String explicitCurrencyFormat(
  String currencyCode,
  String symbol,
  String? locale,
  num amount,
) {
  final shortFormat = NumberFormat.currency(
    locale: locale,
    name: currencyCode,
    symbol: symbol,
  ).format(amount);

  return "$shortFormat $currencyCode";
}

String defaultCurrencyFormat(
  String currencyCode,
  String symbol,
  String locale,
  double amount,
) {
  final format = NumberFormat.currency(
    name: currencyCode,
    symbol: symbol,
    locale: locale,
  );
  return format.format(amount);
}

class SafeList<T> extends ListBase<T> {
  SafeList({
    required this.defaultValue,
    required this.fallbackValue,
    List<T>? values,
  }) : _list = values ?? [];
  final List<T> _list;
  final T defaultValue;
  final T fallbackValue;

  @override
  T operator [](int index) =>
      index >= 0 && index < _list.length ? _list[index] : fallbackValue;

  @override
  void operator []=(int index, T value) => _list[index] = value;

  @override
  int get length => _list.length;

  @override
  T get first => _list.isNotEmpty ? _list.first! : fallbackValue;

  @override
  T get last => _list.isNotEmpty ? _list.last! : fallbackValue;

  @override
  set length(int value) {
    if (value < _list.length) {
      _list.length = value;
    } else {
      _list.addAll(List.filled(value - _list.length, defaultValue));
    }
  }

  @override
  void add(T element) => _list.add(element);

  @override
  void insert(int index, T element) => index >= 0 && index <= _list.length
      ? _list.insert(index, element)
      : fallbackValue;

  @override
  T removeAt(int index) => index >= 0 && index < _list.length
      ? _list.removeAt(index)
      : fallbackValue;

  @override
  void clear() => _list.clear();

  @override
  String toString() => _list.toString();

  /// Returns the element at the specified index or null if the index is out of range.
  T? safeGet(int index) =>
      index >= 0 && index < _list.length ? _list[index] : null;

  /// Replaces the element at the specified index with the new element.
  void safeSet(int index, T element) => index >= 0 && index < _list.length
      ? _list[index] = element
      : fallbackValue;

  bool listContains(T value) => _list.contains(value);
}

String getCurrentMethodName() {
  final frames = StackTrace.current.toString().split('\n');
  final frame = frames.elementAtOrNull(1);

  // Example frame:
  // #1  LoggerAnalyticsClient.trackAppOpen (package:logger/logger.dart:4)
  if (frame != null) {
    final tokens = frame.split(' ');
    final methodName = tokens.elementAtOrNull(tokens.length - 2);
    if (methodName != null) {
      final methodTokens = methodName.split('.');
      return methodTokens.lastOrNull ?? "";
    }
  }
  return '';
}

Future<TimeOfDay?> pickTime({
  required TimeOfDay selectedTime,
  required BuildContext context,
  required TextEditingController timeController,
}) async {
  final picked = await showTimePicker(
    context: context,
    initialTime: selectedTime,
    builder: (context, child) {
      return MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
        child: child!,
      );
    },
  );
  if (picked != null) {
    selectedTime = picked;
    timeController.text = formatTimeOfDay(picked);
    return picked;
  }
  return null;
}

Future<Widget> getMainView() async {
  // Check if user has a valid token
  final token = await CacheHelper.getSecuredString(
    CacheConstants.userAccessTokenKey,
  );

  if (token == null || token.isEmpty) {
    return const OnboardingView();
  } else {
    // User is logged in, update FCM token on server
    // Run asynchronously to not block app startup
    Future.microtask(() async {
      try {
        final fcmTokenService = di<FcmTokenService>();
        await fcmTokenService.updateFcmTokenOnServer();
        // iOS: the PushKit token is what lets a killed iPhone ring.
        await di<VoipTokenService>().updateVoipTokenOnServer();
      } catch (e) {
        // Log error but don't block app startup
        logI("⚠️ Failed to update FCM token on app start: $e");
      }
    });

    return const NavBar();
  }
}
