import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomSliverAppBar extends StatelessWidget {
  const CustomSliverAppBar({
    this.currentTab,
    this.title,
    this.showNotification = true,
    super.key,
  });

  final Tabs? currentTab;
  final String? title;
  final bool showNotification;

  @override
  Widget build(BuildContext context) {
    if (title != null) {
      return SliverAppBar(
        automaticallyImplyLeading: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          title!,
          style: TextStyle(
            color: AppColors.primaryColor,
            fontWeight: FontWeight.bold,
            fontSize: 18.sp,
          ),
        ),
        leading: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(Icons.arrow_back_ios, color: AppColors.primaryColor)),
      );
    }
    
    return SliverAppBar(
      automaticallyImplyLeading: false,
      expandedHeight: 70.h,
      backgroundColor: Colors.transparent, // Match design background
      elevation: 0,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [

              CircleAvatar(
                radius: 20.r,
                backgroundImage: const NetworkImage("https://i.pravatar.cc/150?img=3"),
              ),
              wGap8,
              Text(
                "مرحبا، احمد", // Welcome, Ahmed
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryColor,
                ),
              ),
            ],
          ),
          if (showNotification)
             IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications_none_outlined, color: AppColors.primaryColor),
              style: IconButton.styleFrom(
                 backgroundColor: Colors.white,
                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
              ),
            ),
        ],
      ),
    );
  }
}
