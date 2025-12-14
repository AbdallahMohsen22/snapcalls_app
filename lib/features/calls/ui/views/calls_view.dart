import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/dial_pad.dart';
import 'package:snapcalls_app/generated/assets.dart';

class CallsView extends StatelessWidget {
  const CallsView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> calls = [
      {
        "name": "احمد",
        "status": "مكالمة فائتة",
        "time": "06:02 م",
        "type": "missed",
      },
      {
        "name": "سامي محمد",
        "status": "مكالمة صادرة",
        "time": "06:02 م",
        "type": "outgoing",
      },
      {
        "name": "سامي محمد",
        "status": "مكالمة صادرة",
        "time": "06:02 م",
        "type": "outgoing",
      },
    ];

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            const CustomSliverAppBar(),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(bottom: 12.h),
                      child: Text(
                        "مكالمات", // Scheduled Calls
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
                        "عرض الكل", // Scheduled Calls
                        style: CustomTextStyle.k400RegularF12,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final item = calls[index];
                  return Padding(
                    padding: EdgeInsets.only(
                      bottom: 12.h,
                      left: 16.w,
                      right: 16.w,
                    ), // Separator replacement
                    child: Container(
                      padding: EdgeInsets.all(12.r),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16.r),
                        border: Border.all(
                          color: Colors.blue.withOpacity(0.3),
                        ), // Blue border for standard
                      ),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              context.pushNamed(userProfilePageRoute);
                            },
                            child: CircleAvatar(
                              backgroundImage: NetworkImage(
                                "https://i.pravatar.cc/150?img=${index + 10}",
                              ),
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item["name"],
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.sp,
                                  color: AppColors.primaryColor,
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Row(
                                children: [
                                  Text(
                                    "${item["status"]} ${item["time"]}",
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                  SizedBox(width: 4.w),
                                  Icon(
                                    item["type"] == "missed"
                                        ? Icons.call_missed
                                        : Icons.call_made,
                                    color: item["type"] == "missed"
                                        ? Colors.red
                                        : Colors.green,
                                    size: 14.sp,
                                  ),
                                ],
                              ),
                            ],
                          ),

                          const Spacer(),

                          //if (index == 0) ...[
                          PopupMenuButton<String>(
                            offset: const Offset(0, 50),
                            color: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            onSelected: (value) {
                              debugPrint("Selected $value for video call");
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
                                color: index == 0 ? AppColors.primaryColor: null, // Highlighted action
                                borderRadius: BorderRadius.circular(12.r),
                                border:  Border.all(
                                  color: index == 0 ? AppColors.primaryColor : AppColors.greyColor,
                                ),
                              ),
                              padding: EdgeInsets.all(8.r),
                              child: Icon(
                                Icons.videocam_outlined,
                                color: index == 0 ? Colors.white : AppColors.greyColor,
                              ),
                            ),
                          ),
                          //],
                          SizedBox(width: 8.w),

                          PopupMenuButton<String>(
                            offset: const Offset(0, 50),
                            color: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            onSelected: (value) {
                              debugPrint("Selected $value for voice call");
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
                    ),
                  );
                },
                childCount: calls.length,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => const DialPad(),
          );
        },
        backgroundColor: AppColors.primaryColor,
        child: const Icon(Icons.dialpad, color: Colors.white),
      ),
    );
  }
}
