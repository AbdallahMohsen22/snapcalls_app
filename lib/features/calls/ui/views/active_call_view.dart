import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/generated/assets.dart';

class ActiveCallView extends StatelessWidget {
  const ActiveCallView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Top Video Section
            SizedBox(
              height: 300.h,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    "https://i.pravatar.cc/150?img=11",
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    top: 16.h,
                    left: 16.w,
                    child: Container(
                      width: 80.w,
                      height: 100.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(color: Colors.white, width: 2),
                        image: const DecorationImage(
                          image: NetworkImage(
                            "https://i.pravatar.cc/150?img=3",
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                decoration: BoxDecoration(
                  color: const Color(
                    0xFFF0F6FA,
                  ), // Light blueish grey from design
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24.r),
                    topRight: Radius.circular(24.r),
                  ),
                ),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "الاسم رباعي",
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "00 : 00",
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: 8.w),
                          SvgPicture.asset(
                            Assets.svgsActiveScheduled,
                            height: 20.h,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "السبب",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16.sp,
                        ),
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      "هذه المكالمة بغرض التحدث في ما جرى بالاجتماع الخاص بالجمعية العمومية للبنك المركزي",
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 14.sp,
                      ),
                    ),
                    SizedBox(height: 20.h),

                    // Reduce Time Control
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "تقليل الوقت",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16.sp,
                        ),
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.primaryColor,
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.add, color: Colors.white),
                            onPressed: () {},
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 25.w),
                          child: Text(
                            "0",
                            style: TextStyle(
                              fontSize: 25.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.primaryColor),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: IconButton(
                            icon: const Icon(
                              Icons.remove,
                              color: AppColors.primaryColor,
                            ),
                            onPressed: () {},
                          ),
                        ),
                      ],
                    ),

                    const Spacer(),

                    Text(
                      "00 : 00",
                      style: TextStyle(
                        fontSize: 32.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),

                    SizedBox(height: 20.h),

                    // Action Buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildActionButton(
                          Icons.mic_off_outlined,
                          outlined: true,
                        ),
                        SizedBox(width: 20.w),
                        _buildActionButton(
                          Icons.videocam_off_outlined,
                          outlined: true,
                        ),
                        SizedBox(width: 20.w),
                        _buildActionButton(
                          Icons.call_end,
                          color: Colors.transparent,
                          iconColor: Colors.red,
                          isEndCall: true,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(
    IconData icon, {
    bool outlined = false,
    Color? color,
    Color? iconColor,
    bool isEndCall = false,
  }) {
    if (isEndCall) {
      return Container(
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.red),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Icon(icon, color: Colors.red, size: 28.sp),
      );
    }
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.red),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Icon(icon, color: Colors.red, size: 28.sp),
    );
  }
}
