import 'package:flutter/foundation.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/features/calls/data/models/call_session_response_model.dart';
import 'package:snapcalls_app/features/calls/data/repositories/call_repository.dart';
import 'package:snapcalls_app/features/scheduled/data/models/get_all_scheduled_calls_response_model.dart';
import 'package:snapcalls_app/features/scheduled/data/repositories/scheduled_repository.dart';

/// Fills in the call reason for an incoming call when the push didn't carry
/// it (the incoming-call push currently has neither `reason` nor
/// `scheduled_call_id`).
///
/// Lookup order, stopping at the first reason found:
/// 1. The call session itself (`GET call/{id}`), which may carry `reason`
///    and links to its scheduled call via `scheduled_call_id`.
/// 2. That scheduled call (`GET scheduled-calls/{id}`).
/// 3. The receiver's accepted scheduled calls: one with this caller that is
///    due around now.
///
/// Every request is time-boxed and failures are swallowed - the ringing
/// screen must never wait on, or break because of, this lookup.
class IncomingCallDetailsResolver {
  IncomingCallDetailsResolver._();

  static const _requestTimeout = Duration(seconds: 4);

  /// How far from "now" a scheduled call may be to count as this call.
  static const _scheduleWindow = Duration(hours: 2);

  static Future<CallSessionResponseModel> resolve(
    CallSessionResponseModel call,
  ) async {
    final session = call.session;
    if (session == null || _hasText(session.reason)) return call;

    String? reason;
    var scheduledCallId = session.scheduledCallId;

    // 1. The call session.
    try {
      final details = await di<CallRepository>()
          .getCallDetails(session.id)
          .timeout(_requestTimeout);
      reason = _clean(details.reason);
      scheduledCallId ??= details.scheduledCallId;
    } catch (e) {
      debugPrint('ℹ️ Incoming call ${session.id}: no call details ($e)');
    }

    // 2. Its scheduled call.
    if (reason == null && scheduledCallId != null) {
      try {
        final scheduled = await di<ScheduledRepository>()
            .getScheduledCallDetails(scheduledCallId)
            .timeout(_requestTimeout);
        reason = _clean(scheduled.reason);
      } catch (e) {
        debugPrint('ℹ️ Scheduled call $scheduledCallId: not loaded ($e)');
      }
    }

    // 3. A scheduled call with this caller that is due around now.
    if (reason == null && scheduledCallId == null) {
      try {
        final page = await di<ScheduledRepository>()
            .getAllScheduledCalls(1)
            .timeout(_requestTimeout);
        reason = _clean(
          _closestScheduledCall(
            page.data ?? const [],
            callerId: session.callerId,
            receiverId: session.receiverId,
          )?.reason,
        );
      } catch (e) {
        debugPrint('ℹ️ Scheduled calls lookup failed ($e)');
      }
    }

    if (reason == null) return call;
    return call.copyWith(session: session.copyWith(reason: reason));
  }

  static ScheduledCallModel? _closestScheduledCall(
    List<ScheduledCallModel> calls, {
    required int callerId,
    required int? receiverId,
  }) {
    final now = DateTime.now();
    ScheduledCallModel? best;
    Duration? bestDistance;
    for (final call in calls) {
      final time = call.callDateTime?.toLocal();
      if (time == null || call.callerId != callerId) continue;
      if (receiverId != null && call.receiverId != receiverId) continue;
      if (call.status == 'cancelled' || call.status == 'rejected') continue;
      final distance = time.difference(now).abs();
      if (distance > _scheduleWindow) continue;
      if (bestDistance == null || distance < bestDistance) {
        best = call;
        bestDistance = distance;
      }
    }
    return best;
  }

  static bool _hasText(String? value) => value?.trim().isNotEmpty ?? false;

  static String? _clean(String? value) =>
      _hasText(value) ? value!.trim() : null;
}
