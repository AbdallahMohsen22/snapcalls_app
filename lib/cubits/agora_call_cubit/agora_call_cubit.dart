import 'package:bloc/bloc.dart';
import 'package:snapcalls_app/core/services/agora_service.dart';
import 'package:snapcalls_app/cubits/agora_call_cubit/agora_call_state.dart';

class AgoraCallCubit extends Cubit<AgoraCallState> {
  AgoraCallCubit() : super(const AgoraCallState.initial());

  final AgoraService _agoraService = AgoraService();

  Future<void> initialize() async {
    emit(const AgoraCallState.initializing());

    // Set up callbacks
    _agoraService.onRemoteUserJoined = (remoteUid) {
      onRemoteUserJoined(remoteUid);
    };
    _agoraService.onRemoteUserLeft = (remoteUid) {
      onRemoteUserLeft(remoteUid);
    };
    _agoraService.onError = (message) {
      emit(AgoraCallState.error(message: message));
    };

    final success = await _agoraService.initialize();
    if (!success) {
      emit(const AgoraCallState.error(message: 'Failed to initialize Agora'));
    }
  }

  Future<void> joinChannel({
    required String channelName,
    String? token,
    int? uid,
  }) async {
    emit(const AgoraCallState.joining());
    final success = await _agoraService.joinChannel(
      channelName: channelName,
      token: token,
      uid: uid,
    );
    if (success) {
      emit(
        AgoraCallState.joined(
          channelName: channelName,
          localUid: _agoraService.localUid ?? 0,
        ),
      );
    } else {
      emit(const AgoraCallState.error(message: 'Failed to join channel'));
    }
  }

  Future<void> leaveChannel() async {
    emit(const AgoraCallState.leaving());
    await _agoraService.leaveChannel();
    emit(const AgoraCallState.left());
  }

  Future<void> toggleMute() async {
    final success = await _agoraService.toggleMute();
    if (success) {
      emit(AgoraCallState.muted(isMuted: _agoraService.isMuted));
    }
  }

  Future<void> toggleVideo() async {
    final success = await _agoraService.toggleVideo();
    if (success) {
      emit(
        AgoraCallState.videoToggled(
          isVideoEnabled: _agoraService.isVideoEnabled,
        ),
      );
    }
  }

  Future<void> toggleSpeaker() async {
    final success = await _agoraService.toggleSpeaker();
    if (success) {
      emit(
        AgoraCallState.speakerToggled(
          isSpeakerEnabled: _agoraService.isSpeakerEnabled,
        ),
      );
    }
  }

  Future<void> switchCamera() async {
    final success = await _agoraService.switchCamera();
    if (success) {
      emit(const AgoraCallState.cameraSwitched());
    }
  }

  void onRemoteUserJoined(int remoteUid) {
    emit(AgoraCallState.remoteUserJoined(remoteUid: remoteUid));
  }

  void onRemoteUserLeft(int remoteUid) {
    emit(AgoraCallState.remoteUserLeft(remoteUid: remoteUid));
  }

  @override
  Future<void> close() async {
    await _agoraService.dispose();
    return super.close();
  }
}
