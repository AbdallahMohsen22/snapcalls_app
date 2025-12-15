import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/generated/assets.dart';
import 'package:snapcalls_app/features/home/ui/dialogs/schedule_call_dialog.dart';

class ScheduledCallsList extends StatelessWidget {
  const ScheduledCallsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child: Text(
                context.tr.scheduledCalls, // Scheduled Calls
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
                context.tr.viewAll, // Scheduled Calls
                style: CustomTextStyle.k400RegularF12,
              ),
            ),
          ],
        ),
        // Placeholder list items mainly matching design
        _buildScheduledItem(
          context,
          "سامي محمد",
          "الجمعة",
          "17-10-2025  11:30 ص",
          "https://i.pravatar.cc/150?img=11",
        ),
        SizedBox(height: 10.h),
        _buildScheduledItem(
          context,
          "محمد احمد",
          "الجمعة",
          "17-10-2025  11:30 ص",
          "https://i.pravatar.cc/150?img=12",
        ),
      ],
    );
  }

  Widget _buildScheduledItem(
    BuildContext context,
    String name,
    String day,
    String time,
    String imgUrl,
  ) {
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
          CircleAvatar(
            backgroundImage: NetworkImage(imgUrl),
            radius: 20.r,
          ),
          SizedBox(width: 9.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14.sp,
                  color: AppColors.primaryColor,
                ),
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
            ],
          ),
          SizedBox(width: 12.w),

          const Spacer(),

          Text(
            "10د",
            style: TextStyle(color: Colors.grey, fontSize: 12.sp),
          ),
          SizedBox(width: 8.w),
          GestureDetector(
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => const ScheduleCallDialog(),
              );
            },
            child: SvgPicture.asset(
                Assets.svgsInactiveScheduled,
              height: 20.h,
            ),
          ),
          SizedBox(width: 8.w),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade200),
              borderRadius: BorderRadius.circular(8.r),
            ),
            padding: const EdgeInsets.all(8),
            child: const Icon(Icons.call_outlined, color: Colors.grey),
          ),

        ],
      ),
    );
  }
}
