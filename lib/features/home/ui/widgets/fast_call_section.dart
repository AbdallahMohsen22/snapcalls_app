import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/router/routes.dart';
import 'package:snapcalls_app/generated/assets.dart';

class FastCallSection extends StatelessWidget {
  const FastCallSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "اتصال سريع",
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryColor,
                ),
              ), // Fast Call
              Text(
                "عرض الكل",
                style: CustomTextStyle.k400RegularF12,
              ), // View All
            ],
          ),
        ),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 4,
          separatorBuilder: (context, index) => SizedBox(height: 12.h),
          itemBuilder: (context, index) {
            final names = ["احمد", "سامي محمد", "سامي محمد", "سامي محمد"];
            final status = [
              "مكالمة فائتة 06:02 م",
              "مكالمة صادرة 06:02 م",
              "مكالمة فائتة",
              "مكالمة صادرة",
            ];
            return GestureDetector(
              onTap: () {
                context.pushNamed(activeCallPageRoute);
              },
              child: Container(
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
                        backgroundImage: NetworkImage(
                          "https://i.pravatar.cc/150?img=${index + 20}",
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          names[index],
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14.sp,
                            color: AppColors.primaryColor,
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              status[index],
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12.sp,
                              ),
                            ),
                            SizedBox(width: 4.w),
                            Icon(
                              index % 2 == 0
                                  ? Icons.call_received
                                  : Icons.call_made,
                              size: 14.sp,
                              color: index % 2 == 0 ? Colors.red : Colors.green,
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
              ), // Close GestureDetector for Active Call
            ); // Close Return
          },
        ),
      ],
    );
  }
}
