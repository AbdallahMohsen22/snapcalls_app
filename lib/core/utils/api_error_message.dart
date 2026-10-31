import 'package:dio/dio.dart';
import 'package:snapcalls_app/core/exceptions/base/failure_class.dart';
import 'package:snapcalls_app/generated/l10n.dart';

/// User-facing text for any error, in the current app language.
///
/// Order: the server's own `message` (the server localizes it from the
/// Accept-Language header), the first validation error, the translated
/// [Failure] from the error interceptor, then a translated generic message.
/// Never returns raw exception dumps like "DioException [bad response]...".
String apiErrorMessage(Object? error, {String? fallback}) {
  if (error is DioException) {
    final data = error.response?.data;
    if (data is Map) {
      final message = data['message'];
      if (message is String && message.trim().isNotEmpty) return message;

      final errors = data['errors'];
      if (errors is Map && errors.isNotEmpty) {
        final first = errors.values.first;
        if (first is List && first.isNotEmpty && first.first is String) {
          return first.first as String;
        }
        if (first is String && first.isNotEmpty) return first;
      }

      final errorText = data['error'];
      if (errorText is String && errorText.trim().isNotEmpty) return errorText;
    }
    final inner = error.error;
    if (inner is Failure && inner.message.isNotEmpty) return inner.message;
  }
  if (error is Failure && error.message.isNotEmpty) return error.message;
  return fallback ?? S.current.somethingWentWrong;
}
