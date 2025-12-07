import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/generated/assets.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.notifications_none_outlined), // Placeholder for Notification Icon
          style: IconButton.styleFrom(
             backgroundColor: Colors.white,
             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
          ),
        ),
        Row(
          children: [
            Text(
              "مرحبا، احمد", // "Welcome, Ahmed"
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryColor, // Use generic primary color
              ),
            ),
            SizedBox(width: 8.w),
            CircleAvatar(
              radius: 20.r,
              backgroundImage: const NetworkImage("https://i.pravatar.cc/150?img=3"), // Placeholder
            ),
          ],
        ),
      ],
    );
  }
}
