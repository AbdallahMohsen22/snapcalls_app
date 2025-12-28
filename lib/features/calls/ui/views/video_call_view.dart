import 'dart:async';
import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/services/agora_service.dart';
import 'package:snapcalls_app/cubits/agora_call_cubit/agora_call_cubit.dart';
import 'package:snapcalls_app/cubits/agora_call_cubit/agora_call_state.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_state.dart'
    as calls_state;
import 'package:snapcalls_app/features/calls/data/models/call_session_response_model.dart';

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

class _VideoCallViewState extends State<VideoCallView> {
  final AgoraCallCubit _agoraCallCubit = AgoraCallCubit();
  final AgoraService _agoraService = AgoraService();
  Timer? _callTimer;
  int _callDuration = 0;
  final Set<int> _remoteUids = {};

  @override
  void initState() {
    super.initState();
    _initializeCall();
  }

  Future<void> _initializeCall() async {
    await _agoraCallCubit.initialize();
    await _agoraCallCubit.joinChannel(
      channelName: widget.callSession.channelName ?? '',
      token: widget.callSession.token,
      uid: widget.callSession.callerId,
    );
    _startCallTimer();
  }

  void _startCallTimer() {
    _callTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _callDuration++;
      });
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

    // End call session on server
    if (mounted) {
      context.read<CallsCubit>().endCallSession(widget.callSession.id);
    }
  }

  @override
  void dispose() {
    _callTimer?.cancel();
    _agoraCallCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _agoraCallCubit,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: MultiBlocListener(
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
                      setState(() {
                        _remoteUids.add(remoteUid);
                      });
                    },
                    remoteUserLeft: (remoteUid) {
                      setState(() {
                        _remoteUids.remove(remoteUid);
                      });
                      // If remote user left, we might want to end the call session too
                      _endCall();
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

                        // Show call summary on the home screen
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "انتهت المكالمة. المدة: ${callSession?.durationSeconds ?? 0} ثانية",
                            ),
                            behavior: SnackBarBehavior.floating,
                            backgroundColor: Colors.green,
                          ),
                        );
                      }
                    },
                    endCallError: (message) {
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(message)),
                        );
                        // Still go home if ending failed but we tried
                        Navigator.of(context).pop();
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
                  children: [
                    // Video views
                    _buildVideoViews(),

                    // Top overlay with user info
                    Positioned(
                      top: 20.h,
                      left: 0,
                      right: 0,
                      child: _buildTopOverlay(),
                    ),

                    // Bottom controls
                    Positioned(
                      bottom: 40.h,
                      left: 0,
                      right: 0,
                      child: _buildCallControls(),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildVideoViews() {
    final agoraService = AgoraService();

    return Stack(
      fit: StackFit.expand,
      children: [
        // Remote video (full screen)
        if (_remoteUids.isNotEmpty && widget.isVideoCall)
          ..._remoteUids.map((uid) => _buildRemoteVideo(uid)),

        // Local video (small overlay)
        if (widget.isVideoCall && agoraService.isVideoEnabled)
          Positioned(
            top: 60.h,
            right: 16.w,
            child: Container(
              width: 120.w,
              height: 160.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: _buildLocalVideo(),
              ),
            ),
          ),

        // Placeholder when no video
        if (!widget.isVideoCall || !agoraService.isVideoEnabled)
          Container(
            color: Colors.grey[900],
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 60.r,
                    backgroundColor: Colors.grey[700],
                    child: Icon(
                      Icons.person,
                      size: 60.sp,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    widget.callSession.receiver?.name ?? 'User',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildLocalVideo() {
    final agoraService = AgoraService();
    if (agoraService.engine == null) {
      return Container(color: Colors.grey[800]);
    }

    return AgoraVideoView(
      controller: VideoViewController(
        rtcEngine: agoraService.engine!,
        canvas: const VideoCanvas(uid: 0),
      ),
    );
  }

  Widget _buildRemoteVideo(int uid) {
    final agoraService = AgoraService();
    if (agoraService.engine == null) {
      return Container(color: Colors.grey[800]);
    }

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

  Widget _buildTopOverlay() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Call duration
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: Colors.black54,
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Text(
              _formatDuration(_callDuration),
              style: TextStyle(
                color: Colors.white,
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // User name
          Text(
            widget.callSession.receiver?.name ?? 'User',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCallControls() {
    final agoraService = AgoraService();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 32.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Mute button
          _buildControlButton(
            icon: agoraService.isMuted ? Icons.mic_off : Icons.mic,
            onPressed: () => _agoraCallCubit.toggleMute(),
            isActive: !agoraService.isMuted,
          ),

          // Video toggle (only for video calls)
          if (widget.isVideoCall)
            _buildControlButton(
              icon: agoraService.isVideoEnabled
                  ? Icons.videocam
                  : Icons.videocam_off,
              onPressed: () => _agoraCallCubit.toggleVideo(),
              isActive: agoraService.isVideoEnabled,
            ),

          // Speaker button
          _buildControlButton(
            icon: agoraService.isSpeakerEnabled
                ? Icons.volume_up
                : Icons.volume_off,
            onPressed: () => _agoraCallCubit.toggleSpeaker(),
            isActive: agoraService.isSpeakerEnabled,
          ),

          // Switch camera (only for video calls)
          if (widget.isVideoCall)
            _buildControlButton(
              icon: Icons.flip_camera_ios,
              onPressed: () => _agoraCallCubit.switchCamera(),
            ),

          // End call button
          _buildControlButton(
            icon: Icons.call_end,
            onPressed: _endCall,
            isEndCall: true,
          ),
        ],
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required VoidCallback onPressed,
    bool isActive = true,
    bool isEndCall = false,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 56.w,
        height: 56.h,
        decoration: BoxDecoration(
          color: isEndCall
              ? Colors.red
              : isActive
              ? Colors.white.withOpacity(0.2)
              : Colors.red.withOpacity(0.7),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: 24.sp,
        ),
      ),
    );
  }
}
