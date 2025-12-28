import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/router/routes.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart';
import 'package:snapcalls_app/cubits/users_cubit/users_cubit.dart';
import 'package:snapcalls_app/cubits/users_cubit/users_state.dart';
import 'package:snapcalls_app/features/home/data/models/get_all_users_response_model.dart';
import 'package:snapcalls_app/features/home/ui/dialogs/schedule_call_dialog.dart';
import 'package:snapcalls_app/generated/assets.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_state.dart'
    as calls_state;
import 'package:snapcalls_app/core/shared/widgets/cached_network_image_wrapper.dart';

class FastCallSection extends StatefulWidget {
  const FastCallSection({super.key});

  @override
  State<FastCallSection> createState() => _FastCallSectionState();
}

class _FastCallSectionState extends State<FastCallSection> {
  @override
  void initState() {
    super.initState();
    context.read<UsersCubit>().getAllUsers();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CallsCubit, calls_state.CallsState>(
      listener: (context, state) {
        state.maybeWhen(
          startCallSuccess: (callSession) {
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
              SnackBar(content: Text(message)),
            );
          },
          orElse: () {},
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  context.tr.fastCall,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryColor,
                  ),
                ),
                Text(
                  context.tr.viewAll,
                  style: CustomTextStyle.k400RegularF12,
                ),
              ],
            ),
          ),
          BlocBuilder<UsersCubit, UsersState>(
            builder: (context, state) {
              return state.maybeWhen(
                loading: () => ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 4,
                  separatorBuilder: (context, index) => SizedBox(height: 12.h),
                  itemBuilder: (context, index) => _buildSkeletonItem(),
                ),
                loaded: (users) {
                  if (users.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 20.h),
                        child: Text(
                          "لا توجد مستخدمين",
                          style: CustomTextStyle.k400RegularF14,
                        ),
                      ),
                    );
                  }
                  final displayUsers = users.take(4).toList();
                  return ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: displayUsers.length,
                    separatorBuilder: (context, index) =>
                        SizedBox(height: 12.h),
                    itemBuilder: (context, index) {
                      final user = displayUsers[index];
                      return _buildUserItem(context, user, index);
                    },
                  );
                },
                error: (message) => Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 20.h),
                    child: Text(
                      message,
                      style: TextStyle(color: Colors.red, fontSize: 12.sp),
                    ),
                  ),
                ),
                orElse: () => const SizedBox.shrink(),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSkeletonItem() {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20.r,
            backgroundColor: Colors.grey.shade300,
          ),
          SizedBox(width: 12.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 100.w,
                height: 14.h,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
              SizedBox(height: 8.h),
              Container(
                width: 80.w,
                height: 12.h,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
            ],
          ),
          const Spacer(),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12.r),
            ),
            padding: EdgeInsets.all(8.r),
            child: Icon(
              Icons.videocam_outlined,
              color: Colors.grey.shade300,
            ),
          ),
          SizedBox(width: 8.w),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12.r),
            ),
            padding: EdgeInsets.all(8.r),
            child: Icon(
              Icons.call_outlined,
              color: Colors.grey.shade300,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserItem(BuildContext context, AllUsersModel user, int index) {
    final userName = user.name ?? "مستخدم";
    final avatarUrl = user.avatar ?? "https://i.pravatar.cc/150?img=${user.id}";
    final statuses = [
      "مكالمة فائتة 06:02 م",
      "مكالمة صادرة 06:02 م",
      "مكالمة فائتة",
      "مكالمة صادرة",
    ];
    final status = statuses[index % statuses.length];
    final isMissedCall = index % 2 == 0;

    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              context.pushNamed(userProfilePageRoute);
            },
            child: CircleAvatar(
              radius: 20.r,
              backgroundColor: AppColors.primaryColor.withValues(alpha: 0.1),
              child: (avatarUrl.isNotEmpty)
                  ? CachedNetworkImageWrapper(
                      imageUrl: avatarUrl.startsWith('http')
                          ? avatarUrl
                          : "https://snapcall.coddiv.com/$avatarUrl",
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
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  userName,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14.sp,
                    color: AppColors.primaryColor,
                  ),
                ),
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        status,
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 12.sp,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Icon(
                      isMissedCall ? Icons.call_received : Icons.call_made,
                      size: 14.sp,
                      color: isMissedCall ? Colors.red : Colors.green,
                    ),
                  ],
                ),
              ],
            ),
          ),
          PopupMenuButton<String>(
            offset: const Offset(0, 50),
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
            onSelected: (value) async {
              if (value == 'schedule') {
                final result = await showDialog(
                  context: context,
                  builder: (dialogContext) => BlocProvider(
                    create: (context) => di<ScheduledCubit>(),
                    child: ScheduleCallDialog(receiverId: user.id),
                  ),
                );
                if (result == true && context.mounted) {
                  context.read<ScheduledCubit>().getScheduledCalls(
                    isRefresh: true,
                  );
                }
              } else if (value == 'instant') {
                context.read<CallsCubit>().startCallSession(
                  receiverId: user.id,
                  type: 'video',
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
                color: index == 0 ? AppColors.primaryColor : null,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: index == 0
                      ? AppColors.primaryColor
                      : AppColors.greyColor,
                ),
              ),
              padding: EdgeInsets.all(8.r),
              child: Icon(
                Icons.videocam_outlined,
                color: index == 0 ? Colors.white : AppColors.greyColor,
              ),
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
              if (value == 'schedule') {
                final result = await showDialog(
                  context: context,
                  builder: (dialogContext) => BlocProvider(
                    create: (context) => di<ScheduledCubit>(),
                    child: ScheduleCallDialog(receiverId: user.id),
                  ),
                );
                if (result == true && context.mounted) {
                  context.read<ScheduledCubit>().getScheduledCalls(
                    isRefresh: true,
                  );
                }
              } else if (value == 'instant') {
                context.read<CallsCubit>().startCallSession(
                  receiverId: user.id,
                  type: 'audio',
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
              child: const Icon(
                Icons.call_outlined,
                color: Colors.grey,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
