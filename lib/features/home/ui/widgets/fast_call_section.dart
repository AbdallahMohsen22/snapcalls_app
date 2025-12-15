import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/router/routes.dart';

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
                context.tr.quickConnection,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryColor,
                ),
              ), // Fast Call
              Text(
                context.tr.viewAll,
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


                    if (index == 0) ...[
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor, // Highlighted action
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        padding: EdgeInsets.all(8.r),
                        child: const Icon(
                          Icons.videocam_outlined,
                          color: Colors.white,
                        ),
                      ),
                    ],
                    SizedBox(width: 8.w),
                    Container(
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
