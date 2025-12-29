import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:snapcalls_app/core/constants/agora_constants.dart';

class AgoraService {
  static final AgoraService _instance = AgoraService._internal();
  factory AgoraService() => _instance;
  AgoraService._internal();

  RtcEngine? _engine;
  bool _isInitialized = false;
  bool _isJoined = false;
  int? _localUid;
  String? _channelName;
  String? _token;
  bool _isMuted = false;
  bool _isVideoEnabled = true;
  bool _isSpeakerEnabled = true;

  // Callbacks
  Function(int remoteUid)? onRemoteUserJoined;
  Function(int remoteUid)? onRemoteUserLeft;
  Function(String message)? onError;

  // Getters
  bool get isInitialized => _isInitialized;
  bool get isJoined => _isJoined;
  int? get localUid => _localUid;
  String? get channelName => _channelName;
  bool get isMuted => _isMuted;
  bool get isVideoEnabled => _isVideoEnabled;
  bool get isSpeakerEnabled => _isSpeakerEnabled;
  RtcEngine? get engine => _engine;

  /// Initialize Agora RTC Engine
  Future<bool> initialize({bool isVideo = true}) async {
    _isVideoEnabled = isVideo;
    if (_isInitialized && _engine != null) {
      if (isVideo) {
        await _engine!.enableVideo();
      } else {
        await _engine!.disableVideo();
      }
      return true;
    }

    try {
      _engine = createAgoraRtcEngine();
      await _engine!.initialize(
        RtcEngineContext(
          appId: AgoraConstants.appId,
          channelProfile: ChannelProfileType.channelProfileCommunication,
        ),
      );

      // Enable/Disable video based on call type
      if (_isVideoEnabled) {
        await _engine!.enableVideo();
        await _engine!.startPreview();
      } else {
        await _engine!.disableVideo();
      }
      await _engine!.enableAudio();

      // Set up event handlers
      _engine!.registerEventHandler(
        RtcEngineEventHandler(
          onJoinChannelSuccess: (RtcConnection connection, int elapsed) {
            _isJoined = true;
            _localUid = connection.localUid;
          },
          onUserJoined: (RtcConnection connection, int remoteUid, int elapsed) {
            onRemoteUserJoined?.call(remoteUid);
          },
          onUserOffline:
              (
                RtcConnection connection,
                int remoteUid,
                UserOfflineReasonType reason,
              ) {
                onRemoteUserLeft?.call(remoteUid);
              },
          onLeaveChannel: (RtcConnection connection, RtcStats stats) {
            _isJoined = false;
            _localUid = null;
          },
          onError: (ErrorCodeType err, String msg) {
            onError?.call(msg);
          },
        ),
      );

      _isInitialized = true;
      return true;
    } catch (e) {
      debugPrint('Error initializing Agora: $e');
      return false;
    }
  }

  Future<bool>? _permissionRequest;

  /// Request permissions for camera and microphone
  Future<bool> requestPermissions() async {
    if (_permissionRequest != null) return _permissionRequest!;

    _permissionRequest = _performRequestPermissions();
    try {
      return await _permissionRequest!;
    } finally {
      _permissionRequest = null;
    }
  }

  Future<bool> _performRequestPermissions() async {
    final statuses = await [
      Permission.camera,
      Permission.microphone,
    ].request();

    return statuses[Permission.camera] == PermissionStatus.granted &&
        statuses[Permission.microphone] == PermissionStatus.granted;
  }

  /// Join a channel
  Future<bool> joinChannel({
    required String channelName,
    String? token,
    int? uid,
  }) async {
    if (!_isInitialized || _engine == null) {
      final initialized = await initialize();
      if (!initialized) {
        return false;
      }
    }

    // Request permissions
    final hasPermissions = await requestPermissions();
    if (!hasPermissions) {
      onError?.call("Permissions not granted");
      return false;
    }

    try {
      _channelName = channelName;
      _token = token;

      // For video calls, we should start preview before joining
      if (_isVideoEnabled) {
        await _engine!.startPreview();
      }

      await _engine!.joinChannel(
        token: token ?? '',
        channelId: channelName,
        uid: uid ?? 0,
        options: ChannelMediaOptions(
          clientRoleType: ClientRoleType.clientRoleBroadcaster,
          channelProfile: ChannelProfileType.channelProfileCommunication,
          publishMicrophoneTrack: true,
          publishCameraTrack: _isVideoEnabled,
          autoSubscribeAudio: true,
          autoSubscribeVideo: true,
        ),
      );

      return true;
    } catch (e) {
      debugPrint('Error joining channel: $e');
      onError?.call(e.toString());
      return false;
    }
  }

  /// Leave the channel
  Future<void> leaveChannel() async {
    if (_engine != null) {
      if (_isJoined) {
        await _engine!.leaveChannel();
      }
      _isJoined = false;
      _localUid = null;
      _channelName = null;
      _token = null;
    }
  }

  /// Toggle mute/unmute
  Future<bool> toggleMute() async {
    if (_engine == null) return false;

    try {
      _isMuted = !_isMuted;
      await _engine!.muteLocalAudioStream(_isMuted);
      return true;
    } catch (e) {
      debugPrint('Error toggling mute: $e');
      return false;
    }
  }

  /// Toggle video on/off
  Future<bool> toggleVideo() async {
    if (_engine == null) return false;

    try {
      _isVideoEnabled = !_isVideoEnabled;
      // Use both muteLocalVideoStream and enableLocalVideo for better compatibility
      await _engine!.muteLocalVideoStream(!_isVideoEnabled);
      await _engine!.enableLocalVideo(_isVideoEnabled);
      return true;
    } catch (e) {
      debugPrint('Error toggling video: $e');
      return false;
    }
  }

  /// Toggle speaker
  Future<bool> toggleSpeaker() async {
    if (_engine == null) return false;

    try {
      _isSpeakerEnabled = !_isSpeakerEnabled;
      // Some devices require a slight delay or being in joined state
      await _engine!.setEnableSpeakerphone(_isSpeakerEnabled);
      return true;
    } catch (e) {
      debugPrint('Error toggling speaker: $e');
      return false;
    }
  }

  /// Switch camera
  Future<bool> switchCamera() async {
    if (_engine == null) return false;

    try {
      await _engine!.switchCamera();
      return true;
    } catch (e) {
      debugPrint('Error switching camera: $e');
      return false;
    }
  }

  /// Dispose and cleanup
  Future<void> dispose() async {
    if (_engine != null) {
      await leaveChannel();
      // Wait a bit for leave channel to process
      await Future.delayed(const Duration(milliseconds: 200));
      await _engine!.release();
      _engine = null;
      _isInitialized = false;
    }
  }
}
