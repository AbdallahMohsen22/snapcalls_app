import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:vibration/vibration.dart';

/// Plays a looping ringtone + vibration pattern while an incoming call is
/// ringing. Owned entirely by [CallsCubit] - [start] is called from
/// `receiveIncomingCall`, [stop] from `_dismissIncomingCall` (covers
/// answer/reject/remote-end uniformly) - rather than by any screen's
/// initState/dispose, so it stays correct regardless of navigation.
class RingtoneService {
  static final RingtoneService _instance = RingtoneService._internal();
  factory RingtoneService() => _instance;
  RingtoneService._internal();

  final AudioPlayer _player = AudioPlayer();
  bool _isRinging = false;

  Future<void> start() async {
    if (_isRinging) return;
    _isRinging = true;

    try {
      // iOS: play through the playback category (audible with the screen
      // locked or the ringer switch off, like a real incoming call) and
      // keep the device awake while ringing.
      await _player.setAudioContext(
        AudioContextConfig(respectSilence: false, stayAwake: true).build(),
      );
      await _player.setReleaseMode(ReleaseMode.loop);
      await _player.play(AssetSource('audio/ringtone.wav'));
    } catch (e) {
      debugPrint('⚠️ RingtoneService: could not play ringtone asset: $e');
    }

    try {
      if (await Vibration.hasVibrator()) {
        unawaited(Vibration.vibrate(pattern: const [0, 800, 500], repeat: 0));
      }
    } catch (e) {
      debugPrint('⚠️ RingtoneService: vibration unavailable: $e');
    }
  }

  Future<void> stop() async {
    if (!_isRinging) return;
    _isRinging = false;
    try {
      await _player.stop();
    } catch (_) {}
    try {
      unawaited(Vibration.cancel());
    } catch (_) {}
  }
}
