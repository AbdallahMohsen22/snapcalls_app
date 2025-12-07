import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/router/routes.dart';
import 'package:snapcalls_app/generated/assets.dart';

class UserProfileView extends StatelessWidget {
  const UserProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Custom Header with curved bottom and circles
            SizedBox(
              height: 320.h,
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  // Blue Background
                  Container(
                    height: 500.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(50.r),
                        bottomRight: Radius.circular(50.r),
                      ),
                    ),
                  ),
                   // Decorative Circles (Approximation)
                  Positioned(
                    top: 90.h,
                    left: -70.w,
                    child: CircleAvatar(radius: 80.r, backgroundColor: Colors.white.withOpacity(0.1), child: SvgPicture.asset(Assets.svgsLeftShape)),
                  ),


                  Positioned(
                    top: 90.h,
                    right: -70.w,
                    child: CircleAvatar(radius: 80.r, backgroundColor: Colors.white.withOpacity(0.1)),
                  ),
                  Positioned(
                    top: -20.h,
                    left: 130.w,
                    child: CircleAvatar(radius: 50.r, backgroundColor: Colors.white.withOpacity(0.1)),
                  ),

                  Positioned(
                    top: 130.h,
                    left: 145.w,
                    child: CircleAvatar(radius: 40.r, backgroundColor: Colors.white.withOpacity(0.1)),
                  ),
                  
                  // App Bar Elements (Back Button)
                  Positioned(
                    top: 50.h,
                    left: 16.w,
                    right: 16.w,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                         const SizedBox(), // Spacer
                         IconButton(
                           icon: const Icon(Icons.arrow_forward_ios, color: Colors.white),
                           onPressed: () => Navigator.pop(context),
                         ),
                      ],
                    ),
                  ),

                  // Profile Image
                  Positioned(
                    bottom: -55.h,
                    child: Container(
                      padding: EdgeInsets.all(4.r),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24.r),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20.r),
                        child: Image.network(
                          "https://i.pravatar.cc/150?img=11",
                          width: 120.w,
                          height: 120.h,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            SizedBox(height: 60.h),
            Text("احمد عبد الرحمن", style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: Colors.black)),
            Text("مدير الموارد البشرية", style: TextStyle(fontSize: 14.sp, color: Colors.grey)),
            
            SizedBox(height: 20.h),
            
            // Action Buttons
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                   _buildActionButton(Icons.chat_bubble_outline, "محادثة", onTap: () => context.pushNamed(chatPageRoute)),
                   SizedBox(width: 10.w),
                   _buildActionButton(Icons.videocam_outlined, "فيديو"),
                   SizedBox(width: 10.w),
                   _buildActionButton(Icons.call_outlined, "اتصال"),
                ],
              ),
            ),
            
            SizedBox(height: 30.h),
            
            // Bio Section
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                   Text("نبذة", style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.primaryColor)),
                   SizedBox(height: 10.h),
                   Container(
                     padding: EdgeInsets.all(16.r),
                     decoration: BoxDecoration(
                       color: const Color(0xFFF0F6FA), // Light blue-grey
                       borderRadius: BorderRadius.circular(16.r),
                     ),
                     child: Text(
                       "مصمم UI/UX يرى أن الجمال الحقيقي في التفاصيل الصغيرة، وأن التصميم ليس ما تراه فقط بل ما تشعر به حين تستخدمه. أبحث دائمًا عن المعنى خلف الأشياء، عن فكرة تتحول إلى أثر، وعن توازن يجمع بين الإحساس والوظيفة. أكتب وأصمم لأترك أثرًا جميلاً حيث أمر، وأؤمن أن التغيير يبدأ من فكرة صادقة تُترجم إلى فعل.",
                       textAlign: TextAlign.right,
                       style: TextStyle(height: 1.5, fontSize: 14.sp, color: Colors.black87),
                     ),
                   ),
                ],
              ),
            ),
            
            SizedBox(height: 30.h),
             // Schedule Call Button
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16.w),
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: SvgPicture.asset(Assets.svgsActiveScheduled,height: 20.h,), // Using available icon
                label: const Text("جدولة مكالمة"),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primaryColor,
                  side: const BorderSide(color: AppColors.primaryColor),
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                  textStyle: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
                ),
              ),
            ),
             SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label, {VoidCallback? onTap}) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.primaryColor),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(label, style: TextStyle(color: AppColors.primaryColor, fontWeight: FontWeight.bold, fontSize: 12.sp)),
              SizedBox(width: 5.w),
              Icon(icon, color: AppColors.primaryColor, size: 20.sp),
            ],
          ),
        ),
      ),
    );
  }
}
