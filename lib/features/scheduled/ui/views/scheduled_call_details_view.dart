import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_state.dart';
import 'package:snapcalls_app/features/auth/data/repositories/auth_repository.dart';
import 'package:snapcalls_app/features/scheduled/data/models/get_all_scheduled_calls_response_model.dart';
import 'package:intl/intl.dart';

class ScheduledCallDetailsView extends StatefulWidget {
  const ScheduledCallDetailsView({super.key});

  @override
  State<ScheduledCallDetailsView> createState() =>
      _ScheduledCallDetailsViewState();
}

class _ScheduledCallDetailsViewState extends State<ScheduledCallDetailsView> {
  int? _currentUserId;

  @override
  void initState() {
    super.initState();
    _fetchCurrentUser();
  }

  Future<void> _fetchCurrentUser() async {
    final authRepo = di<AuthRepository>();
    final user = await authRepo.getUserData();
    if (mounted) {
      setState(() {
        _currentUserId = user?.id;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final int? callId = args?['callId'];

    if (callId == null) {
      return Scaffold(
        body: Center(child: Text(context.tr.callErrorMissingId)),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr.callDetails, style: CustomTextStyle.kTextStyleF20.copyWith()),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: BlocBuilder<ScheduledCubit, ScheduledState>(
        builder: (context, state) {
          return state.maybeWhen(
            getCallDetailsLoading: () =>
                const Center(child: CircularProgressIndicator()),
            getCallDetailsError: (message) =>
                Center(child: Text(message as String)),
            getCallDetailsSuccess: (call) => _buildDetailsBody(context, call),
            orElse: () {
              // If state is not loaded, we trigger loading
              context.read<ScheduledCubit>().getScheduledCallDetails(callId);
              return const Center(child: CircularProgressIndicator());
            },
          );
        },
      ),
    );
  }

  Widget _buildDetailsBody(BuildContext context, ScheduledCallModel call) {
    final dateTime = call.callDateTime ?? DateTime.now();
    final formattedDate = DateFormat('yyyy-MM-dd').format(dateTime);
    final formattedTime = DateFormat('hh:mm a').format(dateTime);

    return SingleChildScrollView(
      padding: EdgeInsets.all(20.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // User Info Section
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Padding(
              padding: EdgeInsets.all(16.r),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 35.r,
                    backgroundColor: AppColors.primaryColor.withValues(
                      alpha: 0.1,
                    ),
                    child:
                        call.receiver?.avatar != null &&
                            call.receiver!.avatar!.isNotEmpty
                        ? CachedNetworkImageWrapper(
                            imageUrl:
                                "https://snapcall.coddiv.com/${call.receiver?.avatar}",
                            height: 40.r,
                            width: 40.r,
                            fit: BoxFit.cover,
                          )
                        : Icon(
                            Icons.person,
                            color: AppColors.primaryColor,
                            size: 24.sp,
                          ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          call.receiver?.name ?? context.tr.unknownName,
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          call.receiver?.phone ?? "",
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  _buildStatusBadge(call.status ?? "pending"),
                ],
              ),
            ),
          ),
          SizedBox(height: 20.h),

          // Call Details Section
          _buildInfoSection(
            title: context.tr.callInformation,
            items: [
              _buildInfoRow(Icons.calendar_today, context.tr.date, formattedDate),
              _buildInfoRow(Icons.access_time, context.tr.time, formattedTime),
              _buildInfoRow(
                Icons.timer_outlined,
                context.tr.callDuration,
                "${call.durationMinutes} ${context.tr.minutesUnit}",
              ),
              _buildInfoRow(
                call.type == 'video' ? Icons.videocam : Icons.call,
                context.tr.callTypeLabel,
                call.type == 'video' ? context.tr.video : context.tr.audioType,
              ),
            ],
          ),
          SizedBox(height: 20.h),

          // Reason Section
          _buildInfoSection(
            title: context.tr.reasonForCall,
            content: Padding(
              padding: EdgeInsets.symmetric(vertical: 8.h),
              child: Text(
                call.reason ?? context.tr.callReasonNotSpecified,
                style: TextStyle(fontSize: 15.sp, height: 1.5),
              ),
            ),
          ),
          SizedBox(height: 30.h),

          // Action Buttons
          if (call.status == 'pending' && call.receiverId == _currentUserId)
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      context.read<ScheduledCubit>().acceptScheduledCall(
                        call.id,
                      );
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: EdgeInsets.symmetric(vertical: 14.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    child: Text(
                      context.tr.accept,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      context.read<ScheduledCubit>().rejectScheduledCall(
                        call.id,
                      );
                      Navigator.pop(context);
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.red),
                      padding: EdgeInsets.symmetric(vertical: 14.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    child: Text(
                      context.tr.reject,
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),

          // if (call.status == 'accepted')
          //   ElevatedButton(
          //     onPressed: () {
          //       // Implement start call logic if needed
          //     },
          //     style: ElevatedButton.styleFrom(
          //       backgroundColor: AppColors.primaryColor,
          //       padding: EdgeInsets.symmetric(vertical: 14.h),
          //       shape: RoundedRectangleBorder(
          //         borderRadius: BorderRadius.circular(12.r),
          //       ),
          //     ),
          //     child: const Text(
          //       "بدء المكالمة الآن",
          //       style: TextStyle(
          //         color: Colors.white,
          //         fontWeight: FontWeight.bold,
          //       ),
          //     ),
          //   ),
        ],
      ),
    );
  }

  Widget _buildInfoSection({
    required String title,
    List<Widget>? items,
    Widget? content,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryColor,
          ),
        ),
        SizedBox(height: 10.h),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Column(
            children: items ?? [content!],
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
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
            style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color color;
    String text;
    switch (status) {
      case 'completed':
        color = Colors.green;
        text = context.tr.callStatusCompleted;
        break;
      case 'ended':
        color = Colors.red;
        text = context.tr.callStatusEnded;
        break;
      case 'cancelled':
        color = Colors.grey;
        text = context.tr.callStatusCancelled;
        break;
      case 'accepted':
        color = Colors.greenAccent;
        text = context.tr.callStatusAccepted;
        break;
      default: //pending
        color = Colors.orange;
        text = context.tr.callStatusPending;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: color),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 12.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
