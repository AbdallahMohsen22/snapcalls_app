import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/extensions/date_extensions.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/router/routes.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_state.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_state.dart'
    as calls_state;
import 'package:snapcalls_app/generated/assets.dart';
import 'package:snapcalls_app/features/home/ui/dialogs/schedule_call_dialog.dart';
import 'package:snapcalls_app/core/shared/widgets/cached_network_image_wrapper.dart';

class ScheduledCallsList extends StatelessWidget {
  const ScheduledCallsList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ScheduledCubit, ScheduledState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: EdgeInsets.only(bottom: 12.h),
                  child: Text(
                    context.tr.scheduledCalls,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(bottom: 12.h),
                  child: Text(
                    context.tr.viewAll,
                    style: CustomTextStyle.k400RegularF12,
                  ),
                ),
              ],
            ),
            state.maybeWhen(
              loading: () => Skeletonizer(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(
                    2,
                    (index) => Padding(
                      padding: EdgeInsets.only(bottom: 10.h),
                      child: _buildScheduledItemPlaceholder(context),
                    ),
                  ),
                ),
              ),
              loaded: (calls, hasReachedMax, currentPage) {
                if (calls.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 20.h),
                      child: Text(
                        "لا توجد مكالمات مجدولة حالياً",
                        style: CustomTextStyle.k400RegularF14,
                      ),
                    ),
                  );
                }

                return Column(
                  children: [
                    ...calls.map(
                      (call) => Padding(
                        padding: EdgeInsets.only(bottom: 10.h),
                        child: GestureDetector(
                          onTap: () {
                            context.pushNamed(
                              scheduledCallDetailsPageRoute,
                              arguments: {'callId': call.id},
                            );
                          },
                          child: _buildScheduledItem(
                            context,
                            call.receiver?.name ?? "Unknown",
                            call.callDateTime?.stringFormat(
                                  DateFormatType.dayOnly,
                                ) ??
                                "",
                            call.callDateTime?.stringFormat(
                                  DateFormatType.shortDateTime,
                                ) ??
                                "",
                            call.receiver?.avatar ?? "",
                            call.durationMinutes?.toString() ?? "0",
                            call.reason ?? "",
                            call.type ?? "",
                            call.status ?? "",
                            receiverId: call.receiverId,
                            scheduledCallId: call.id,
                          ),
                        ),
                      ),
                    ),
                    if (!hasReachedMax)
                      TextButton(
                        onPressed: () {
                          context.read<ScheduledCubit>().getScheduledCalls();
                        },
                        child: Text(
                          context.tr.viewAll,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ),
                  ],
                );
              },
              error: (message) => Center(
                child: Text(
                  message,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
              orElse: () => const SizedBox.shrink(),
            ),
          ],
        );
      },
    );
  }

  Widget _buildScheduledItemPlaceholder(BuildContext context) {
    return _buildScheduledItem(
      context,
      "اسم المستخدم",
      "اليوم",
      "00-00-0000 00:00 م",
      "",
      "00",
      "reason",
      "type",
      "status"
    );
  }

  Widget _buildScheduledItem(
    BuildContext context,
    String name,
    String day,
    String time,
    String imgUrl,
    String duration,
      String? reason, String? type, String? status,{
    int? receiverId,
    int? scheduledCallId,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.shade100),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
      child: Row(
        children: [
          Container(
            width: 40.r,
            height: 40.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey.shade100,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20.r),
              child: CachedNetworkImageWrapper(
                imageUrl: imgUrl.startsWith('http')
                    ? imgUrl
                    : "https://snapcall.coddiv.com/$imgUrl",
                height: 40.r,
                width: 40.r,
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 9.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14.sp,
                    color: AppColors.primaryColor,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 10.h),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      day,
                      style: TextStyle(color: Colors.orange, fontSize: 12.sp),
                    ),
                    Text(
                      "$time   ",
                      style: TextStyle(color: Colors.orange, fontSize: 12.sp),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                Text(
                  reason ?? "",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14.sp,
                    color: AppColors.black,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 10.h),
              ],
            ),
          ),
          SizedBox(width: 12.w),
          const Spacer(),
          Text(
            "$durationد",
            style: TextStyle(color: Colors.grey, fontSize: 12.sp),
          ),
          SizedBox(width: 8.w),
          GestureDetector(
            onTap: () async {
              if (receiverId != null) {
                final result = await showDialog(
                  context: context,
                  builder: (dialogContext) => BlocProvider(
                    create: (context) => di<ScheduledCubit>(),
                    child: ScheduleCallDialog(receiverId: receiverId),
                  ),
                );
                if (result == true && context.mounted) {
                  context.read<ScheduledCubit>().getScheduledCalls(
                    isRefresh: true,
                  );
                }
              }
            },
            child: SvgPicture.asset(
              Assets.svgsInactiveScheduled,
              height: 20.h,
            ),
          ),
          SizedBox(width: 8.w),
          PopupMenuButton<String>(
            offset: const Offset(0, 50),
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
            onSelected: (value) async {
              if (value == 'schedule' && receiverId != null) {
                final result = await showDialog(
                  context: context,
                  builder: (dialogContext) => BlocProvider(
                    create: (context) => di<ScheduledCubit>(),
                    child: ScheduleCallDialog(receiverId: receiverId),
                  ),
                );
                if (result == true && context.mounted) {
                  context.read<ScheduledCubit>().getScheduledCalls(
                    isRefresh: true,
                  );
                }
              } else if (value == 'instant') {
                context.read<CallsCubit>().startCallSession(
                  scheduledCallId: scheduledCallId,
                  receiverId: receiverId,
                  type: type == 'audio' ? 'audio' : 'video',
                );
              }
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              PopupMenuItem<String>(
                value: 'instant',
                child: Row(
                  children: [
                    SvgPicture.asset(
                      Assets.svgsInactiveCall,
                      height: 20.h,
                    ),
                    SizedBox(width: 8.w),
                    Text('اتصال فوري', style: TextStyle(fontSize: 14.sp)),
                  ],
                ),
              ),
              PopupMenuItem<String>(
                value: 'schedule',
                child: Row(
                  children: [
                    SvgPicture.asset(
                      Assets.svgsInactiveScheduled,
                      height: 20.h,
                    ),
                    SizedBox(width: 8.w),
                    Text('جدولة', style: TextStyle(fontSize: 14.sp)),
                  ],
                ),
              ),
            ],
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(12.r),
              ),
              padding: EdgeInsets.all(8.r),
              child: Icon(
                type == "video" ? Icons.videocam_outlined : Icons.call_outlined,
                color: Colors.grey,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
