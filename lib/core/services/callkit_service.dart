import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';
import 'package:uuid/uuid.dart';

/// Thin wrapper around `flutter_callkit_incoming`, iOS-only.
///
/// Android keeps its existing, already-working custom ringing screen (FCM +
/// full-screen-intent notification) - this service is never invoked there.
/// On iOS, a killed or backgrounded app can only be woken to ring via a
/// PushKit VoIP push, which Apple requires be reported to CallKit within
/// seconds (see `ios/Runner/AppDelegate.swift`, which does the actual
/// reporting natively and is what triggers this app's Dart code to run at
/// all in the killed-app case). This class provides the Dart-side half:
/// ending a CallKit call once resolved, and reading the VoIP push token.
class CallKitService {
  CallKitService._();

  static const _uuid = Uuid();

  /// Maps our backend's integer session ids to the UUID string CallKit
  /// requires, so the rest of the app can keep working with plain ints.
  static final Map<int, String> _sessionIdToCallKitId = {};

  static String callKitIdFor(int sessionId) =>
      _sessionIdToCallKitId.putIfAbsent(sessionId, _uuid.v4);

  static int? sessionIdFromExtra(Map<String, dynamic>? extra) {
    final raw = extra?['sessionId'];
    if (raw is int) return raw;
    if (raw is String) return int.tryParse(raw);
    return null;
  }

  /// Tells CallKit the call is resolved (answered elsewhere, rejected,
  /// ended) so its native UI doesn't keep ringing after we already know
  /// the outcome via our own API calls.
  static Future<void> endCall(int sessionId) async {
    if (!Platform.isIOS) return;
    try {
      final callKitId = _sessionIdToCallKitId.remove(sessionId);
      if (callKitId != null) {
        await FlutterCallkitIncoming.endCall(callKitId);
        return;
      }
      // Calls reported natively from a VoIP push (AppDelegate.swift) get
      // their CallKit UUID there, so they're not in our map - find them by
      // the sessionId stored in `extra`. Without this the iPhone kept
      // ringing after the caller hung up.
      final active = await FlutterCallkitIncoming.activeCalls();
      for (final call in active) {
        if (sessionIdFromExtra(call.extra) == sessionId) {
          await FlutterCallkitIncoming.endCall(call.id);
        }
      }
    } catch (e) {
      debugPrint("⚠️ CallKitService: failed to end call: $e");
    }
  }

  /// Fetches the current VoIP push token, or null if none/not iOS.
  static Future<String?> getVoipToken() async {
    if (!Platform.isIOS) return null;
    try {
      return await FlutterCallkitIncoming.getDevicePushTokenVoIP();
    } catch (e) {
      debugPrint("⚠️ CallKitService: failed to read VoIP token: $e");
      return null;
    }
  }
}
