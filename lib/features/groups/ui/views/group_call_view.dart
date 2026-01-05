import 'dart:async';
import 'dart:ui';
import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart' hide UserModel;
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/services/agora_service.dart';
import 'package:snapcalls_app/cubits/agora_call_cubit/agora_call_cubit.dart';
import 'package:snapcalls_app/cubits/agora_call_cubit/agora_call_state.dart';
import 'package:snapcalls_app/cubits/groups_cubit/groups_cubit.dart';
import 'package:snapcalls_app/cubits/groups_cubit/groups_state.dart';
import 'package:snapcalls_app/features/auth/data/repositories/auth_repository.dart';
import 'package:snapcalls_app/features/groups/data/models/start_group_call_response_model.dart';

class GroupCallView extends StatefulWidget {
  const GroupCallView({
    required this.callResponse,
    super.key,
  });

  final StartGroupCallResponseModel callResponse;

  @override
  State<GroupCallView> createState() => _GroupCallViewState();
}

class _GroupCallViewState extends State<GroupCallView>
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

    // Assuming group calls are audio for now, or we can check if there's a type field
    await _agoraCallCubit.initialize(isVideo: false);
    await _agoraCallCubit.joinChannel(
      channelName: widget.callResponse.groupCall?.agoraChannel ?? '',
      token: widget.callResponse.agoraToken,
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
      final isOwner = widget.callResponse.role == 'owner';

      if (isOwner && widget.callResponse.groupCall != null) {
        context.read<GroupsCubit>().endGroupCall(
          widget.callResponse.groupCall!.id,
        );
      } else {
        Navigator.of(context).pop();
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
                    }
                  },
                );
              },
            ),
            BlocListener<GroupsCubit, GroupsState>(
              listener: (context, state) {
                state.maybeWhen(
                  endGroupCallSuccess: () {
                    if (mounted) {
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
                fit: StackFit.expand,
                children: [
                  _buildBackground(),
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
    return Stack(
      fit: StackFit.expand,
      children: [
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Theme.of(context).primaryColor.withOpacity(0.8),
                Colors.black,
              ],
            ),
          ),
        ),
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
          child: Container(color: Colors.black.withOpacity(0.3)),
        ),
      ],
    );
  }

  Widget _buildOverlayControls() {
    return Column(
      children: [
        SizedBox(height: 80.h),
        _buildGroupInfo(),
        const Spacer(),
        _buildMembersSection(),
        const Spacer(),
        _buildActionButtons(),
        SizedBox(height: 50.h),
      ],
    );
  }

  Widget _buildGroupInfo() {
    final groupName =
        widget.callResponse.groupCall?.group?.name ?? 'Group Call';

    return Column(
      children: [
        _buildPulseAvatar(groupName),
        SizedBox(height: 24.h),
        Text(
          groupName,
          style: TextStyle(
            color: Colors.white,
            fontSize: 28.sp,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          _formatDuration(_callDuration),
          style: TextStyle(
            color: Colors.white70,
            fontSize: 18.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildPulseAvatar(String groupName) {
    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, child) {
        return Stack(
          alignment: Alignment.center,
          children: [
            for (int i = 1; i <= 3; i++)
              Transform.scale(
                scale: 1 + (_pulseController.value * 0.4 * i / 3),
                child: Container(
                  width: 140.r,
                  height: 140.r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Theme.of(context).primaryColor.withOpacity(
                      0.15 * (1 - _pulseController.value),
                    ),
                  ),
                ),
              ),
            Container(
              width: 140.r,
              height: 140.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    Theme.of(context).primaryColor,
                    Theme.of(context).primaryColor.withOpacity(0.7),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: Theme.of(context).primaryColor.withOpacity(0.3),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  groupName.isNotEmpty
                      ? groupName.substring(0, 1).toUpperCase()
                      : 'G',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 48.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildMembersSection() {
    return Column(
      children: [
        Text(
          'Active Members: ${_remoteUids.length + 1}',
          style: TextStyle(
            color: Colors.white70,
            fontSize: 14.sp,
          ),
        ),
        SizedBox(height: 16.h),
        SizedBox(
          height: 60.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            itemCount: _remoteUids.length + 1,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                child: CircleAvatar(
                  radius: 25.r,
                  backgroundColor: Colors.white24,
                  child: Icon(Icons.person, color: Colors.white, size: 25.r),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    final agoraService = AgoraService();
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(40.r),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildCircleButton(
            icon: agoraService.isMuted ? Icons.mic_off : Icons.mic,
            onPressed: () {
              _agoraCallCubit.toggleMute();
              setState(() {});
            },
            isActive: !agoraService.isMuted,
          ),
          _buildCircleButton(
            icon: agoraService.isSpeakerEnabled
                ? Icons.volume_up
                : Icons.volume_down,
            onPressed: () {
              _agoraCallCubit.toggleSpeaker();
              setState(() {});
            },
            isActive: agoraService.isSpeakerEnabled,
          ),
          _buildCircleButton(
            icon: Icons.call_end,
            onPressed: _endCall,
            color: Colors.redAccent,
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
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(30.r),
        child: Container(
          width: 60.r,
          height: 60.r,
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
            size: 28.r,
          ),
        ),
      ),
    );
  }
}
