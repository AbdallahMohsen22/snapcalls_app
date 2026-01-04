import 'dart:async';
import 'dart:ui';
import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart' hide UserModel;
import 'package:snapcalls_app/core/services/agora_service.dart';
import 'package:snapcalls_app/cubits/agora_call_cubit/agora_call_cubit.dart';
import 'package:snapcalls_app/cubits/agora_call_cubit/agora_call_state.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_state.dart'
    as calls_state;
import 'package:snapcalls_app/features/calls/data/models/call_session_response_model.dart';
import 'package:snapcalls_app/features/auth/data/repositories/auth_repository.dart';
import 'package:snapcalls_app/features/auth/data/models/user_model.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:cached_network_image/cached_network_image.dart';

class VideoCallView extends StatefulWidget {
  final CallSessionResponseModel callSession;
  final bool isVideoCall;

  const VideoCallView({
    super.key,
    required this.callSession,
    this.isVideoCall = true,
  });

  @override
  State<VideoCallView> createState() => _VideoCallViewState();
}

class _VideoCallViewState extends State<VideoCallView>
    with SingleTickerProviderStateMixin {
  final AgoraCallCubit _agoraCallCubit = AgoraCallCubit();
  Timer? _callTimer;
  int _callDuration = 0;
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
      if (mounted) {
        setState(() {
          _callDuration++;
        });
      }
    });
  }

  String _formatDuration(int seconds) {
    final minutes = seconds ~/ 60;
    final secs = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  Future<void> _endCall() async {
    _callTimer?.cancel();
    await _agoraCallCubit.leaveChannel();

    if (mounted) {
      // Only the caller is allowed to end the call session on the server.
      // Receivers will get a 403 error if they try to call this endpoint.
      final isCaller =
          widget.callSession.role == 'caller' ||
          (widget.callSession.role == null &&
              _myId != null &&
              _myId == widget.callSession.callerId);

      if (isCaller) {
        context.read<CallsCubit>().endCallSession(widget.callSession.id);
      } else {
        // If receiver, we just navigate back locally.
        // The server session will be closed by the caller or by timeout.
        Navigator.of(context).pushNamedAndRemoveUntil(
          bottomNavBarPageRoute,
          (route) => false,
        );
      }
    }
  }

  @override
  void dispose() {
    _callTimer?.cancel();
    _pulseController.dispose();
    _agoraCallCubit.close();
    super.dispose();
  }

  UserModel? _getOtherParty() {
    final isCaller =
        widget.callSession.role == 'caller' ||
        (widget.callSession.role == null &&
            _myId != null &&
            _myId == widget.callSession.callerId);
    return isCaller ? widget.callSession.receiver : widget.callSession.caller;
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _agoraCallCubit,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: MultiBlocListener(
          listeners: [
            BlocListener<AgoraCallCubit, AgoraCallState>(
              listener: (context, state) {
                state.whenOrNull(
                  error: (message) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(message)),
                    );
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
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            "Call ended. Duration: ${_formatDuration(callSession?.durationSeconds ?? _callDuration)}",
                          ),
                          behavior: SnackBarBehavior.floating,
                          backgroundColor: Colors.green,
                        ),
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
              return Stack(
                fit: StackFit.expand,
                children: [
                  _buildBackground(),
                  _buildVideoViews(),
                  _buildOverlayControls(),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildBackground() {
    final otherParty = _getOtherParty();
    final avatar = otherParty?.avatar ?? '';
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
          child: Container(color: Colors.black.withOpacity(0.5)),
        ),
      ],
    );
  }

  Widget _buildVideoViews() {
    final agoraService = AgoraService();
    if (!widget.isVideoCall) return const SizedBox.shrink();

    return Stack(
      fit: StackFit.expand,
      children: [
        // Remote video (full screen)
        if (_remoteUids.isNotEmpty)
          _buildRemoteVideo(_remoteUids.first)
        else
          const Center(
            child: CircularProgressIndicator(color: Colors.white),
          ),

        // Local video (small overlay)
        if (agoraService.isVideoEnabled)
          Positioned(
            top: 50.h,
            right: 20.w,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16.r),
              child: Container(
                width: 100.w,
                height: 150.h,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white24, width: 1),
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
    final name = otherParty?.name ?? 'User';
    final avatar = otherParty?.avatar ?? '';

    return Column(
      children: [
        if (!widget.isVideoCall || _remoteUids.isEmpty) ...[
          _buildPulseAvatar(avatar),
          SizedBox(height: 24.h),
        ],
        Text(
          name,
          style: TextStyle(
            color: Colors.white,
            fontSize: 28.sp,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          _remoteUids.isEmpty
              ? 'Connecting...'
              : _formatDuration(_callDuration),
          style: TextStyle(
            color: Colors.white70,
            fontSize: 16.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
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
                    color: Colors.white.withOpacity(
                      0.15 * (1 - _pulseController.value),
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
                    color: Colors.black.withOpacity(0.3),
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
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      margin: EdgeInsets.symmetric(horizontal: 7.w),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(40.r),
        border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildCircleButton(
            icon: agoraService.isMuted ? Icons.mic_off : Icons.mic,
            onPressed: () => _agoraCallCubit.toggleMute(),
            isActive: !agoraService.isMuted,
          ),
          if (widget.isVideoCall)
            _buildCircleButton(
              icon: agoraService.isVideoEnabled
                  ? Icons.videocam
                  : Icons.videocam_off,
              onPressed: () => _agoraCallCubit.toggleVideo(),
              isActive: agoraService.isVideoEnabled,
            ),
          if (widget.isVideoCall)
            _buildCircleButton(
              icon: Icons.flip_camera_ios,
              onPressed: () => _agoraCallCubit.switchCamera(),
            ),
          _buildCircleButton(
            icon: agoraService.isSpeakerEnabled
                ? Icons.volume_up
                : Icons.volume_down,
            onPressed: () => _agoraCallCubit.toggleSpeaker(),
            isActive: agoraService.isSpeakerEnabled,
          ),
          _buildCircleButton(
            icon: Icons.call_end,
            onPressed: _endCall,
            color: Colors.redAccent,
            isEndCall: true,
          ),
        ],
      ),
    );
  }

  Widget _buildCircleButton({
    required IconData icon,
    required VoidCallback onPressed,
    bool isActive = true,
    Color? color,
    bool isEndCall = false,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(30.r),
        child: Container(
          width: 56.r,
          height: 56.r,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color:
                color ??
                (isActive
                    ? Colors.white.withOpacity(0.2)
                    : Colors.red.withOpacity(0.5)),
          ),
          child: Icon(
            icon,
            color: Colors.white,
            size: 26.r,
          ),
        ),
      ),
    );
  }
}
