import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/features/home/ui/widgets/scheduled_calls_list.dart';

class ScheduledView extends StatelessWidget {
  const ScheduledView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
         child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            child: Column(
              children: [
                // Reusing Header for consistency
                 Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                    CircleAvatar(
                      radius: 20.r,
                      backgroundImage: const NetworkImage("https://i.pravatar.cc/150?img=3"),
                    ),
                    Text(
                      "مرحبا، احمد", 
                      style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: AppColors.primaryColor),
                    ),
                     IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.notifications_none_outlined), 
                      style: IconButton.styleFrom(
                         backgroundColor: Colors.white,
                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                      ),
                    ),
                 ],
               ),
               SizedBox(height: 20.h),
               // Expanded list of scheduled calls
               const Expanded(child: SingleChildScrollView(child: ScheduledCallsList())), 
              ],
            ),
         ),
      ),
    );
  }
}
