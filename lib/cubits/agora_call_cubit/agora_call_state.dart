import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:agora_rtc_engine/agora_rtc_engine.dart';

part 'agora_call_state.freezed.dart';

@freezed
class AgoraCallState with _$AgoraCallState {
  const factory AgoraCallState.initial() = Initial;
  const factory AgoraCallState.initializing() = Initializing;
  const factory AgoraCallState.joining() = Joining;
  const factory AgoraCallState.joined({
    required String channelName,
    required int localUid,
  }) = Joined;
  const factory AgoraCallState.leaving() = Leaving;
  const factory AgoraCallState.left() = Left;
  const factory AgoraCallState.error({required String message}) = Error;

  // Call control states
  const factory AgoraCallState.muted({required bool isMuted}) = Muted;
  const factory AgoraCallState.videoToggled({required bool isVideoEnabled}) = VideoToggled;
  const factory AgoraCallState.speakerToggled({required bool isSpeakerEnabled}) = SpeakerToggled;
  const factory AgoraCallState.cameraSwitched() = CameraSwitched;

  // Remote users
  const factory AgoraCallState.remoteUserJoined({
    required int remoteUid,
  }) = RemoteUserJoined;
  const factory AgoraCallState.remoteUserLeft({
    required int remoteUid,
  }) = RemoteUserLeft;
}

