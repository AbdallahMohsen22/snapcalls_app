import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_state.dart';
import 'package:snapcalls_app/features/auth/data/repositories/auth_repository.dart';
import 'package:snapcalls_app/features/calls/data/models/call_session_response_model.dart';

class CallDetailsView extends StatefulWidget {
  final CallSessionResponseModel call;
  const CallDetailsView({super.key, required this.call});

  @override
  State<CallDetailsView> createState() => _CallDetailsViewState();
}

class _CallDetailsViewState extends State<CallDetailsView> {
  int? _currentUserId;

  @override
  void initState() {
    super.initState();
    _fetchCurrentUser();
  }

  void _fetchCurrentUser() {
    final authRepo = di<AuthRepository>();
    setState(() {
      _currentUserId = authRepo.userNotifier.value?.id;
    });
  }

  String _formatDuration(int? totalSeconds) {
    final secondsUnit = context.tr.secondsUnit;
    if (totalSeconds == null || totalSeconds == 0) return '0 $secondsUnit';
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;
    if (minutes > 0) {
      return '$minutes ${context.tr.minutesUnit} $seconds $secondsUnit';
    } else {
      return '$totalSeconds $secondsUnit';
    }
  }

  @override
  Widget build(BuildContext context) {
    final call = widget.call;
    final dateTime =
        call.session?.startTime?.toLocal() ??
        call.session?.startedAt?.toLocal() ??
        DateTime.now();
    final formattedDate = DateFormat('yyyy-MM-dd').format(dateTime);
    final formattedTime = DateFormat('hh:mm a').format(dateTime);

    String formattedEndTime = context.tr.unknownValue;
    if (call.session?.endedAt != null) {
      formattedEndTime = DateFormat(
        'hh:mm a',
      ).format(call.session!.endedAt!.toLocal());
    } else if (call.session?.startTime != null &&
        call.durationSeconds != null) {
      final endTime = call.session!.startTime!.add(
        Duration(seconds: call.durationSeconds!),
      );
      formattedEndTime = DateFormat('hh:mm a').format(endTime.toLocal());
    }

    final isMissed = call.status == 'missed';
    final isVideo = call.type == 'video';

    // Determine the other user's ID
    final int? otherUserId = (call.callerId == _currentUserId)
        ? (call.receiverId ?? call.receiver?.id)
        : call.callerId;

    return BlocProvider(
      create: (context) => di<CallsCubit>(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            context.tr.callDetails,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Colors.black87),
            onPressed: () => Navigator.pop(context),
          ),
          elevation: 0,
          backgroundColor: Colors.transparent,
        ),
        body: BlocConsumer<CallsCubit, CallsState>(
          listener: (context, state) {
            state.maybeWhen(
              startCallSuccess: (callSession) {
                // Navigate to call screen
                context.pushNamed(
                  videoCallPageRoute,
                  arguments: {
                    'callSession': callSession,
                    'isVideoCall': callSession.type == 'video',
                  },
                );
              },
              startCallError: (message) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(message),
                    backgroundColor: Colors.red,
                  ),
                );
              },
              orElse: () {},
            );
          },
          builder: (context, state) {
            final isLoading = state.maybeMap(
              startCallLoading: (_) => true,
              orElse: () => false,
            );

            return Stack(
              children: [
                SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 10.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Flow Card (Caller -> Receiver)
                      Card(
                        elevation: 4,
                        shadowColor: Colors.black.withOpacity(0.08),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(20.r),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  // Caller
                                  Expanded(
                                    child: Column(
                                      children: [
                                        _buildAvatar(
                                          call.caller?.name,
                                          call.caller?.avatar,
                                        ),
                                        SizedBox(height: 10.h),
                                        Text(
                                          call.caller?.name ?? context.tr.unknownName,
                                          style: TextStyle(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black87,
                                          ),
                                          textAlign: TextAlign.center,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        SizedBox(height: 4.h),
                                        Text(
                                          context.tr.callerLabel,
                                          style: TextStyle(
                                            fontSize: 11.sp,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  // Connection line & Call Icon
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 10.w,
                                    ),
                                    child: Column(
                                      children: [
                                        Icon(
                                          isVideo ? Icons.videocam : Icons.call,
                                          size: 28.sp,
                                          color: isMissed
                                              ? Colors.red
                                              : AppColors.primaryColor,
                                        ),
                                        SizedBox(height: 8.h),
                                        Container(
                                          width: 60.w,
                                          height: 2.h,
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: isMissed
                                                  ? [
                                                      Colors.red.withOpacity(
                                                        0.5,
                                                      ),
                                                      Colors.red,
                                                    ]
                                                  : [
                                                      AppColors.primaryColor
                                                          .withOpacity(0.5),
                                                      AppColors.primaryColor,
                                                    ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  // Receiver
                                  Expanded(
                                    child: Column(
                                      children: [
                                        _buildAvatar(
                                          call.receiver?.name,
                                          call.receiver?.avatar,
                                        ),
                                        SizedBox(height: 10.h),
                                        Text(
                                          call.receiver?.name ??
                                              context.tr.unknownName,
                                          style: TextStyle(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black87,
                                          ),
                                          textAlign: TextAlign.center,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        SizedBox(height: 4.h),
                                        Text(
                                          context.tr.receiverLabel,
                                          style: TextStyle(
                                            fontSize: 11.sp,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 24.h),

                      // Information Grid Section
                      Text(
                        context.tr.sessionInformation,
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryColor,
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Container(
                        padding: EdgeInsets.all(16.r),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: BorderRadius.circular(16.r),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: Column(
                          children: [
                            _buildInfoRow(
                              Icons.calendar_today_outlined,
                              context.tr.date,
                              formattedDate,
                            ),
                            const Divider(height: 20),
                            _buildInfoRow(
                              Icons.access_time,
                              context.tr.startTime,
                              formattedTime,
                            ),
                            const Divider(height: 20),
                            _buildInfoRow(
                              Icons.access_time_filled,
                              context.tr.endTime,
                              formattedEndTime,
                            ),
                            const Divider(height: 20),
                            _buildInfoRow(
                              Icons.timer_outlined,
                              context.tr.callDuration,
                              _formatDuration(call.durationSeconds),
                            ),
                            const Divider(height: 20),
                            _buildInfoRow(
                              isVideo ? Icons.videocam : Icons.call,
                              context.tr.callTypeLabel,
                              isVideo ? context.tr.video : context.tr.audioType,
                            ),
                            const Divider(height: 20),
                            _buildInfoRow(
                              isMissed ? Icons.call_missed : Icons.call_made,
                              context.tr.statusLabel,
                              _getStatusText(call.status),
                              valueColor: isMissed ? Colors.red : Colors.green,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 35.h),

                      // Action Button
                      /*if (otherUserId != null)
                        ElevatedButton(
                          onPressed: isLoading
                              ? null
                              : () {
                                  context.read<CallsCubit>().startCallSession(
                                        receiverId: otherUserId,
                                        type: call.type,
                                      );
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryColor,
                            padding: EdgeInsets.symmetric(vertical: 14.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16.r),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                isVideo ? Icons.videocam : Icons.call,
                                color: Colors.white,
                                size: 20.sp,
                              ),
                              SizedBox(width: 8.w),
                              Text(
                                "إعادة الاتصال الآن",
                                style: TextStyle(
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),*/
                    ],
                  ),
                ),
                if (isLoading)
                  Container(
                    color: Colors.black26,
                    child: const Center(
                      child: CircularProgressIndicator(),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildAvatar(String? name, String? avatarUrl) {
    final initials = name != null && name.isNotEmpty
        ? name.substring(0, 1).toUpperCase()
        : '?';
    return CircleAvatar(
      radius: 36.r,
      backgroundColor: AppColors.primaryColor.withOpacity(0.1),
      child: avatarUrl != null && avatarUrl.isNotEmpty
          ? ClipRRect(
              borderRadius: BorderRadius.circular(36.r),
              child: CachedNetworkImageWrapper(
                imageUrl: "https://snapcall.coddiv.com/$avatarUrl",
                height: 72.r,
                width: 72.r,
                fit: BoxFit.cover,
              ),
            )
          : Text(
              initials,
              style: TextStyle(
                fontSize: 22.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryColor,
              ),
            ),
    );
  }

  Widget _buildInfoRow(
    IconData icon,
    String label,
    String value, {
    Color? valueColor,
  }) {
    return Row(
      children: [
        Icon(icon, size: 20.sp, color: Colors.grey[600]),
        SizedBox(width: 12.w),
        Text(
          label,
          style: TextStyle(fontSize: 14.sp, color: Colors.grey[700]),
        ),
        const Spacer(),
        Text(
          value,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: valueColor ?? Colors.black87,
          ),
        ),
      ],
    );
  }

  String _getStatusText(String status) {
    switch (status.toLowerCase()) {
      case 'missed':
        return context.tr.callNotAnswered;
      case 'completed':
        return context.tr.callStatusCompleted;
      case 'ended':
        return context.tr.callStatusEnded;
      case 'rejected':
        return context.tr.callStatusRejected;
      default:
        return status.toUpperCase();
    }
  }
}
