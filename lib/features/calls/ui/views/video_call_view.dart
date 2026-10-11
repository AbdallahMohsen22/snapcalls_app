import 'dart:async';
import 'dart:ui';
import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart' hide UserModel;
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/services/agora_service.dart';
import 'package:snapcalls_app/cubits/agora_call_cubit/agora_call_cubit.dart';
import 'package:snapcalls_app/cubits/agora_call_cubit/agora_call_state.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_state.dart'
    as calls_state;
import 'package:snapcalls_app/features/auth/data/models/user_model.dart';
import 'package:snapcalls_app/features/auth/data/repositories/auth_repository.dart';
import 'package:snapcalls_app/features/calls/data/models/call_session_response_model.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/call_action_button.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/call_avatar_ring.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/call_duration_limit_pill.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/call_duration_ring.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/call_reason_card.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/call_theme.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/snap_calls_brand_header.dart';
import 'package:vibration/vibration.dart';

class VideoCallView extends StatefulWidget {
  const VideoCallView({
    required this.callSession,
    super.key,
    this.isVideoCall = true,
  });
  final CallSessionResponseModel callSession;
  final bool isVideoCall;

  @override
  State<VideoCallView> createState() => _VideoCallViewState();
}

class _VideoCallViewState extends State<VideoCallView>
    with SingleTickerProviderStateMixin {
  final AgoraCallCubit _agoraCallCubit = AgoraCallCubit();
  Timer? _callTimer;
  int _callDuration = 0;

  /// Seconds both people have been connected - the agreed time limit counts
  /// this, not the time spent ringing.
  int _connectedSeconds = 0;
  bool _endingWarningShown = false;
  bool _isEnding = false;

  /// Warn this long before a time-limited call ends.
  static const _endingWarningSeconds = 30;
  static const _endingSoundAsset = 'assets/audio/call_ending.wav';

  /// The agreed length in seconds, or null for an open-ended call.
  int? get _limitSeconds {
    final minutes = widget.callSession.durationLimitMinutes;
    return minutes == null ? null : minutes * 60;
  }

  /// Seconds left on a time-limited call (null when open-ended).
  int? get _remainingSeconds {
    final limit = _limitSeconds;
    if (limit == null) return null;
    final left = limit - _connectedSeconds;
    return left < 0 ? 0 : left;
  }

  bool get _isInEndingWarning {
    final left = _remainingSeconds;
    return left != null && left <= _endingWarningSeconds;
  }

  final Set<int> _remoteUids = {};
  late AnimationController _pulseController;
  int? _myId;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
    _initializeCall();
  }

  Future<void> _initializeCall() async {
    final authRepo = di<AuthRepository>();
    final user = await authRepo.getUserData();
    _myId = user?.id;

    await _agoraCallCubit.initialize(isVideo: widget.isVideoCall);
    await _agoraCallCubit.joinChannel(
      channelName: widget.callSession.channelName ?? '',
      token: widget.callSession.token,
      uid: _myId ?? 0,
    );
    _startCallTimer();
  }

  void _startCallTimer() {
    _callTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      setState(() {
        _callDuration++;
        if (_remoteUids.isNotEmpty) _connectedSeconds++;
      });
      _checkTimeLimit();
    });
  }

  /// Time-limited calls: warn [_endingWarningSeconds] before the end with a
  /// sound + vibration, then end the call when the time is up.
  void _checkTimeLimit() {
    final left = _remainingSeconds;
    if (left == null || _remoteUids.isEmpty || _isEnding) return;
    if (left <= _endingWarningSeconds && !_endingWarningShown) {
      _endingWarningShown = true;
      _playEndingWarning();
    }
    if (left <= 0) {
      context.showWarningSnackBar(context.tr.callTimeIsUp);
      _endCall();
    }
  }

  Future<void> _playEndingWarning() async {
    unawaited(HapticFeedback.heavyImpact());
    try {
      if (await Vibration.hasVibrator()) {
        unawaited(Vibration.vibrate(pattern: const [0, 400, 150, 400]));
      }
    } catch (_) {}
    // Mixed into the call audio by Agora (only this side hears it); fall
    // back to a plain player if the engine can't play it.
    final played = await AgoraService().playLocalEffect(_endingSoundAsset);
    if (played) return;
    try {
      final player = AudioPlayer();
      await player.play(
        AssetSource(_endingSoundAsset.replaceFirst('assets/', '')),
      );
      player.onPlayerComplete.first.then((_) => player.dispose());
    } catch (e) {
      debugPrint('⚠️ Could not play call-ending warning: $e');
    }
  }

  String _formatDuration(int seconds) {
    final minutes = seconds ~/ 60;
    final secs = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  Future<void> _endCall() async {
    if (_isEnding) return;
    _isEnding = true;
    _callTimer?.cancel();
    await _agoraCallCubit.leaveChannel();

    if (mounted) {
      // The end-call endpoint now allows either party to hang up/decline.
      context.read<CallsCubit>().endCallSession(widget.callSession.id);
    }
  }

  /// The other party ended the call server-side (FCM `call_end` push) - we
  /// just need to leave the Agora channel and back out locally, without
  /// re-POSTing `call/{id}/end` ourselves.
  Future<void> _leaveLocallyAfterRemoteEnd() async {
    _isEnding = true;
    _callTimer?.cancel();
    await _agoraCallCubit.leaveChannel();
    if (!mounted) return;
    Navigator.of(
      context,
    ).pushNamedAndRemoveUntil(bottomNavBarPageRoute, (route) => false);
    context.showSuccessSnackBar(
      context.tr.callEndedWithDuration(_formatDuration(_callDuration)),
    );
  }

  @override
  void dispose() {
    _callTimer?.cancel();
    _pulseController.dispose();
    _agoraCallCubit.close();
    super.dispose();
  }

  bool get _isCaller =>
      widget.callSession.role == 'caller' ||
      (widget.callSession.role == null &&
          _myId != null &&
          _myId == widget.callSession.callerId);

  UserModel? _getOtherParty() =>
      _isCaller ? widget.callSession.receiver : widget.callSession.caller;

  @override
  Widget build(BuildContext context) {
    final showWaitingLayout = _remoteUids.isEmpty && _isCaller;

    return BlocProvider.value(
      value: _agoraCallCubit,
      child: Scaffold(
        backgroundColor: showWaitingLayout
            ? CallTheme.background
            : Colors.black,
        body: MultiBlocListener(
          listeners: [
            BlocListener<AgoraCallCubit, AgoraCallState>(
              listener: (context, state) {
                state.whenOrNull(
                  error: (message) {
                    context.showErrorSnackBar(message);
                  },
                  remoteUserJoined: (remoteUid) {
                    if (mounted) {
                      setState(() {
                        _remoteUids.add(remoteUid);
                      });
                    }
                  },
                  remoteUserLeft: (remoteUid) {
                    if (mounted) {
                      setState(() {
                        _remoteUids.remove(remoteUid);
                      });
                      if (_remoteUids.isEmpty) {
                        _endCall();
                      }
                    }
                  },
                );
              },
            ),
            BlocListener<CallsCubit, calls_state.CallsState>(
              listener: (context, state) {
                state.maybeWhen(
                  endCallSuccess: (callSession) {
                    if (mounted) {
                      Navigator.of(context).pushNamedAndRemoveUntil(
                        bottomNavBarPageRoute,
                        (route) => false,
                      );
                      context.showSuccessSnackBar(
                        context.tr.callEndedWithDuration(
                          _formatDuration(
                            callSession?.durationSeconds ?? _callDuration,
                          ),
                        ),
                      );
                    }
                  },
                  remoteCallEnded: (sessionId) {
                    if (sessionId == widget.callSession.id) {
                      _leaveLocallyAfterRemoteEnd();
                    }
                  },
                  endCallError: (message) {
                    if (mounted && _isEnding) {
                      Navigator.of(context).pushNamedAndRemoveUntil(
                        bottomNavBarPageRoute,
                        (route) => false,
                      );
                    }
                  },
                  orElse: () {},
                );
              },
            ),
          ],
          child: BlocBuilder<AgoraCallCubit, AgoraCallState>(
            builder: (context, state) {
              if (showWaitingLayout) {
                return _buildWaitingLayout();
              }
              return Stack(
                fit: StackFit.expand,
                children: [
                  _buildBackground(),
                  _buildVideoViews(),
                  _buildScrimGradients(),
                  _buildOverlayControls(),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  /// The caller's "waiting for answer" screen — branded dark design shown
  /// before the receiver has joined the Agora channel.
  Widget _buildWaitingLayout() {
    final otherParty = _getOtherParty();
    final name = otherParty?.name.trim();
    final avatar = otherParty?.resolvedAvatarUrl ?? '';

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          children: [
            SizedBox(height: 12.h),
            const SnapCallsBrandHeader(),
            SizedBox(height: 40.h),
            CallAvatarRing(avatarUrl: avatar),
            SizedBox(height: 20.h),
            Text(
              (name == null || name.isEmpty)
                  ? context.tr.defaultUserName
                  : name,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: CallTheme.textPrimary,
                fontSize: 22.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            CallReasonCard(reason: widget.callSession.reason),
            CallDurationLimitPill(
              minutes: widget.callSession.durationLimitMinutes,
            ),
            SizedBox(height: 28.h),
            CallDurationRing(
              label: context.tr.durationShort,
              value: _formatDuration(_callDuration),
            ),
            SizedBox(height: 16.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.graphic_eq_rounded,
                  color: CallTheme.textMuted,
                  size: 16.sp,
                ),
                SizedBox(width: 6.w),
                Text(
                  context.tr.waitingForAnswer,
                  style: TextStyle(color: CallTheme.textMuted, fontSize: 13.sp),
                ),
              ],
            ),
            const Spacer(),
            CallCancelPillButton(label: context.tr.cancelCall, onTap: _endCall),
            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }

  Widget _buildBackground() {
    final otherParty = _getOtherParty();
    final avatar = otherParty?.resolvedAvatarUrl ?? '';
    return Stack(
      fit: StackFit.expand,
      children: [
        if (avatar.isNotEmpty)
          CachedNetworkImage(
            imageUrl: avatar,
            fit: BoxFit.cover,
            errorWidget: (context, url, error) =>
                Container(color: Colors.black),
          )
        else
          Container(color: const Color(0xFF1A1A1A)),
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
          child: Container(color: Colors.black.withValues(alpha: 0.5)),
        ),
      ],
    );
  }

  /// Soft top/bottom gradients so the name, timer and control bar stay
  /// legible over any video feed or background photo.
  Widget _buildScrimGradients() {
    return IgnorePointer(
      child: Column(
        children: [
          Container(
            height: 180.h,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.55),
                  Colors.black.withValues(alpha: 0),
                ],
              ),
            ),
          ),
          const Spacer(),
          Container(
            height: 220.h,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.55),
                  Colors.black.withValues(alpha: 0),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoViews() {
    final agoraService = AgoraService();
    if (!widget.isVideoCall) return const SizedBox.shrink();

    return Stack(
      fit: StackFit.expand,
      children: [
        // Remote video (full screen). While no one has joined yet, the
        // pulsing avatar overlay already communicates "connecting" — no
        // need for a second, competing spinner here.
        if (_remoteUids.isNotEmpty) _buildRemoteVideo(_remoteUids.first),

        // Local video (small overlay)
        if (agoraService.isVideoEnabled)
          Positioned(
            top: 50.h,
            right: 20.w,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18.r),
              child: Container(
                width: 100.w,
                height: 150.h,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white24, width: 1.5),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: _buildLocalVideo(),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildLocalVideo() {
    final agoraService = AgoraService();
    if (agoraService.engine == null) return Container(color: Colors.black);
    return AgoraVideoView(
      controller: VideoViewController(
        rtcEngine: agoraService.engine!,
        canvas: const VideoCanvas(uid: 0),
      ),
    );
  }

  Widget _buildRemoteVideo(int uid) {
    final agoraService = AgoraService();
    if (agoraService.engine == null) return Container(color: Colors.black);
    return AgoraVideoView(
      controller: VideoViewController.remote(
        rtcEngine: agoraService.engine!,
        canvas: VideoCanvas(uid: uid),
        connection: RtcConnection(
          channelId: widget.callSession.channelName ?? '',
        ),
      ),
    );
  }

  Widget _buildOverlayControls() {
    return Column(
      children: [
        SizedBox(height: 60.h),
        _buildUserInfo(),
        const Spacer(),
        _buildActionButtons(),
        SizedBox(height: 50.h),
      ],
    );
  }

  Widget _buildUserInfo() {
    final otherParty = _getOtherParty();
    final name = otherParty?.name.trim();
    final avatar = otherParty?.resolvedAvatarUrl ?? '';
    final isConnecting = _remoteUids.isEmpty;

    return Column(
      children: [
        if (!widget.isVideoCall || isConnecting) ...[
          _buildPulseAvatar(avatar),
          SizedBox(height: 24.h),
        ],
        Text(
          (name == null || name.isEmpty) ? context.tr.defaultUserName : name,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: Colors.white,
            fontSize: 26.sp,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
          ),
        ),
        SizedBox(height: 8.h),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!isConnecting) ...[
              Icon(
                widget.isVideoCall
                    ? Icons.videocam_rounded
                    : Icons.call_rounded,
                color: Colors.white70,
                size: 14.sp,
              ),
              SizedBox(width: 6.w),
            ],
            Text(
              isConnecting
                  ? context.tr.connecting
                  : _remainingSeconds != null
                  ? context.tr.callTimeLeft(_formatDuration(_remainingSeconds!))
                  : _formatDuration(_callDuration),
              style: TextStyle(
                color: _isInEndingWarning ? AppColors.reject : Colors.white70,
                fontSize: 15.sp,
                fontWeight: _isInEndingWarning
                    ? FontWeight.w700
                    : FontWeight.w500,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ],
        ),
        if (!isConnecting && _isInEndingWarning) ...[
          SizedBox(height: 14.h),
          _EndingSoonBanner(
            label: context.tr.callEndsIn30Seconds,
            seconds: _remainingSeconds ?? 0,
          ),
        ],
      ],
    );
  }

  Widget _buildPulseAvatar(String avatar) {
    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, child) {
        return Stack(
          alignment: Alignment.center,
          children: [
            for (int i = 1; i <= 3; i++)
              Transform.scale(
                scale: 1 + (_pulseController.value * 0.5 * i / 3),
                child: Container(
                  width: 120.r,
                  height: 120.r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(
                      alpha: 0.15 * (1 - _pulseController.value),
                    ),
                  ),
                ),
              ),
            Container(
              width: 120.r,
              height: 120.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white24, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.3),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: ClipOval(
                child: avatar.isNotEmpty
                    ? CachedNetworkImage(
                        imageUrl: avatar,
                        fit: BoxFit.cover,
                        placeholder: (context, url) =>
                            const Center(child: CircularProgressIndicator()),
                        errorWidget: (context, url, error) =>
                            Icon(Icons.person, size: 60.r, color: Colors.white),
                      )
                    : Icon(Icons.person, size: 60.r, color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildActionButtons() {
    final agoraService = AgoraService();
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
      margin: EdgeInsets.symmetric(horizontal: 7.w),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(40.r),
        border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildCircleButton(
            icon: agoraService.isMuted
                ? Icons.mic_off_rounded
                : Icons.mic_rounded,
            onPressed: _agoraCallCubit.toggleMute,
            isToggledOn: agoraService.isMuted,
            tooltip: agoraService.isMuted
                ? context.tr.unmuteAudio
                : context.tr.muteAudio,
          ),
          if (widget.isVideoCall)
            _buildCircleButton(
              icon: agoraService.isVideoEnabled
                  ? Icons.videocam_rounded
                  : Icons.videocam_off_rounded,
              onPressed: _agoraCallCubit.toggleVideo,
              isToggledOn: !agoraService.isVideoEnabled,
              tooltip: agoraService.isVideoEnabled
                  ? context.tr.turnOffCamera
                  : context.tr.turnOnCamera,
            ),
          if (widget.isVideoCall)
            _buildCircleButton(
              icon: Icons.flip_camera_ios_rounded,
              onPressed: _agoraCallCubit.switchCamera,
              tooltip: context.tr.switchCameraTooltip,
            ),
          _buildCircleButton(
            icon: agoraService.isSpeakerEnabled
                ? Icons.volume_up_rounded
                : Icons.volume_down_rounded,
            onPressed: _agoraCallCubit.toggleSpeaker,
            tooltip: agoraService.isSpeakerEnabled
                ? context.tr.turnOffSpeaker
                : context.tr.turnOnSpeaker,
          ),
          _buildCircleButton(
            icon: Icons.call_end_rounded,
            onPressed: _endCall,
            color: AppColors.errorColor,
            size: 62.r,
            tooltip: context.tr.endCallTooltip,
          ),
        ],
      ),
    );
  }

  /// [isToggledOn] flips the button to a filled white "on" look — the same
  /// pattern used by most call apps for mic/camera mute state — instead of
  /// tinting it red, which reads as an error rather than a neutral toggle.
  Widget _buildCircleButton({
    required IconData icon,
    required VoidCallback onPressed,
    required String tooltip,
    bool isToggledOn = false,
    Color? color,
    double? size,
  }) {
    final diameter = size ?? 54.r;
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(diameter),
          child: Container(
            width: diameter,
            height: diameter,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color:
                  color ??
                  (isToggledOn
                      ? Colors.white
                      : Colors.white.withValues(alpha: 0.18)),
            ),
            child: Icon(
              icon,
              color: (color == null && isToggledOn)
                  ? Colors.black87
                  : Colors.white,
              size: 26.r,
            ),
          ),
        ),
      ),
    );
  }
}

/// Red pill shown during the last seconds of a time-limited call.
class _EndingSoonBanner extends StatelessWidget {
  const _EndingSoonBanner({required this.label, required this.seconds});

  final String label;
  final int seconds;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 24.w),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: AppColors.reject.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: AppColors.reject.withValues(alpha: 0.7)),
        boxShadow: [
          BoxShadow(
            color: AppColors.reject.withValues(alpha: 0.3),
            blurRadius: 16,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.timer_rounded, color: AppColors.reject, size: 18.sp),
          SizedBox(width: 8.w),
          Flexible(
            child: Text(
              label,
              style: TextStyle(
                color: Colors.white,
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(width: 10.w),
          Text(
            '0:${seconds.toString().padLeft(2, '0')}',
            style: TextStyle(
              color: AppColors.reject,
              fontSize: 15.sp,
              fontWeight: FontWeight.w800,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}
