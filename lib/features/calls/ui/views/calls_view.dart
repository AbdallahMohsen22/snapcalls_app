import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:snapcalls_app/features/calls/widgets/dial_pad.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_state.dart';

class CallsView extends StatelessWidget {
  const CallsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<CallsCubit>()..getCallHistory(),
      child: Scaffold(
        body: SafeArea(
          child: Builder(
            builder: (context) {
              return RefreshIndicator(
                onRefresh: () =>
                    context.read<CallsCubit>().getCallHistory(isRefresh: true),
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    const CustomSliverAppBar(),

                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 12.h,
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  context.tr.calls,
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primaryColor,
                                  ),
                                ),
                                // Text(
                                //   context.tr.viewAll,
                                //   style: TextStyle(
                                //     color: Colors.grey,
                                //     fontSize: 12.sp,
                                //   ),
                                // ),
                              ],
                            ),
                            SizedBox(height: 12.h),
                          ],
                        ),
                      ),
                    ),

                    BlocBuilder<CallsCubit, CallsState>(
                      builder: (context, state) {
                        return state.maybeWhen(
                          loading: () => const SliverFillRemaining(
                            child: Center(child: CircularProgressIndicator()),
                          ),
                          error: (message) => SliverFillRemaining(
                            child: Center(child: Text(message)),
                          ),
                          loaded: (calls) {
                            if (calls.isEmpty) {
                              return SliverFillRemaining(
                                child: Center(
                                  child: Text(context.tr.noCallsYet),
                                ),
                              );
                            }
                            return SliverPadding(
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              sliver: SliverList.separated(
                                itemCount: calls.length,
                                separatorBuilder: (context, index) =>
                                    SizedBox(height: 12.h),
                                itemBuilder: (context, index) {
                                  final call = calls[index];
                                  final isMissed = call.status == 'missed';
                                  final isVideo = call.type == 'video';
                                  final startTime = call.session?.startTime
                                      ?.toLocal();
                                  final timeStr = startTime != null
                                      ? "${startTime.hour.toString().padLeft(2, '0')}:${startTime.minute.toString().padLeft(2, '0')}"
                                      : '';
                                  final dateStr = startTime != null
                                      ? "${startTime.day}/${startTime.month}/${startTime.year}"
                                      : '';

                                  return GestureDetector(
                                    onTap: () {
                                      context.pushNamed(
                                        callDetailsPageRoute,
                                        arguments: call,
                                      );
                                    },
                                    child: Container(
                                      padding: EdgeInsets.all(16.r),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(20.r),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(0.05),
                                            blurRadius: 10,
                                            offset: const Offset(0, 4),
                                          ),
                                        ],
                                        border: Border.all(
                                          color: isMissed
                                              ? Colors.red.withOpacity(0.1)
                                              : Colors.blue.withOpacity(0.1),
                                        ),
                                      ),
                                      child: Column(
                                        children: [
                                          Row(
                                            children: [
                                              _buildUserAvatar(
                                                call.caller?.name ?? context.tr.callerLabel,
                                                call.caller?.avatar,
                                              ),
                                              SizedBox(width: 8.w),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      call.caller?.name ??
                                                          context.tr.unknownName,
                                                      style: TextStyle(
                                                        fontSize: 13.sp,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.black87,
                                                      ),
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                    Text(
                                                      context.tr.callerLabel,
                                                      style: TextStyle(
                                                        fontSize: 10.sp,
                                                        color: Colors.grey,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 8.w,
                                                ),
                                                child: Icon(
                                                  isVideo
                                                      ? Icons.videocam
                                                      : Icons.call,
                                                  size: 20.sp,
                                                  color: isMissed
                                                      ? Colors.red
                                                      : AppColors.primaryColor,
                                                ),
                                              ),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.end,
                                                  children: [
                                                    Text(
                                                      call.receiver?.name ??
                                                          context.tr.unknownName,
                                                      style: TextStyle(
                                                        fontSize: 13.sp,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.black87,
                                                      ),
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      textAlign: TextAlign.end,
                                                    ),
                                                    Text(
                                                      context.tr.receiverLabel,
                                                      style: TextStyle(
                                                        fontSize: 10.sp,
                                                        color: Colors.grey,
                                                      ),
                                                      textAlign: TextAlign.end,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              SizedBox(width: 8.w),
                                              _buildUserAvatar(
                                                call.receiver?.name ?? context.tr.receiverLabel,
                                                call.receiver?.avatar,
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 12.h),
                                          const Divider(height: 1),
                                          SizedBox(height: 12.h),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  Icon(
                                                    isMissed
                                                        ? Icons.call_missed
                                                        : Icons.call_made,
                                                    color: isMissed
                                                        ? Colors.red
                                                        : Colors.green,
                                                    size: 16.sp,
                                                  ),
                                                  SizedBox(width: 4.w),
                                                  Text(
                                                    _statusLabel(context, call.status),
                                                    style: TextStyle(
                                                      fontSize: 11.sp,
                                                      fontWeight: FontWeight.w600,
                                                      color: isMissed
                                                          ? Colors.red
                                                          : Colors.green,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Text(
                                                "$dateStr  |  $timeStr",
                                                style: TextStyle(
                                                  fontSize: 11.sp,
                                                  color: Colors.grey[600],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                          orElse: () => const SliverToBoxAdapter(
                            child: SizedBox.shrink(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        // floatingActionButton: FloatingActionButton(
        //   onPressed: () {
        //     showModalBottomSheet(
        //       context: context,
        //       isScrollControlled: true,
        //       backgroundColor: Colors.transparent,
        //       builder: (context) => const DialPad(),
        //     );
        //   },
        //   backgroundColor: AppColors.primaryColor,
        //   child: const Icon(Icons.dialpad, color: Colors.white),
        // ),
      ),
    );
  }

  String _statusLabel(BuildContext context, String status) {
    switch (status.toLowerCase()) {
      case 'missed':
        return context.tr.callNotAnswered;
      case 'completed':
        return context.tr.callStatusCompleted;
      case 'accepted':
        return context.tr.callStatusAccepted;
      case 'pending':
        return context.tr.callStatusPending;
      case 'ended':
        return context.tr.callStatusEnded;
      case 'cancelled':
      case 'rejected':
        return context.tr.callStatusCancelled;
      default:
        return status.toUpperCase();
    }
  }

  Widget _buildUserAvatar(String name, String? avatar) {
    return Container(
      width: 40.r,
      height: 40.r,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey.shade200, width: 2),
      ),
      child: ClipOval(
        child: avatar != null && avatar.isNotEmpty
            ? CachedNetworkImageWrapper(
                imageUrl: avatar.startsWith('http')
                    ? avatar
                    : "https://snapcall.coddiv.com/$avatar",
                fit: BoxFit.cover,
                useAvatarPlaceholder: true,
              )
            : Container(
                color: Colors.grey.shade100,
                child: Center(
                  child: Icon(
                    Icons.person,
                    color: Colors.grey.shade400,
                    size: 24.sp,
                  ),
                ),
              ),
      ),
    );
  }
}
