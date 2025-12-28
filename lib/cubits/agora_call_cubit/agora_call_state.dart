import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:agora_rtc_engine/agora_rtc_engine.dart';

part 'agora_call_state.freezed.dart';

@freezed
class AgoraCallState with _$AgoraCallState {
  const factory AgoraCallState.initial() = _Initial;
  const factory AgoraCallState.initializing() = _Initializing;
  const factory AgoraCallState.joining() = _Joining;
  const factory AgoraCallState.joined({
    required String channelName,
    required int localUid,
  }) = _Joined;
  const factory AgoraCallState.leaving() = _Leaving;
  const factory AgoraCallState.left() = _Left;
  const factory AgoraCallState.error({required String message}) = _Error;

  // Call control states
  const factory AgoraCallState.muted(bool isMuted) = _Muted;
  const factory AgoraCallState.videoToggled(bool isVideoEnabled) =
      _VideoToggled;
  const factory AgoraCallState.speakerToggled(bool isSpeakerEnabled) =
      _SpeakerToggled;
  const factory AgoraCallState.cameraSwitched() = _CameraSwitched;

  // Remote users
  const factory AgoraCallState.remoteUserJoined(int remoteUid) =
      _RemoteUserJoined;
  const factory AgoraCallState.remoteUserLeft(int remoteUid) = _RemoteUserLeft;
}
