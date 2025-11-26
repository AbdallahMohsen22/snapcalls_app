import 'package:snapcalls_app/core/theme/app_colors.dart';
import 'package:snapcalls_app/core/theme/app_text_styles.dart';
import 'package:snapcalls_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OrderTrackingItem extends StatelessWidget {
  const OrderTrackingItem({
    required this.title,
    required this.dateTime,
    super.key,
    this.isCompleted = false,
  });

  final String title;
  final String dateTime;
  final bool isCompleted;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      trailing: SvgPicture.asset(
        Assets.svgsDone,
        width: 30.w,
        height: 30.h,
      ),
      title: Text(
        title,
        style: CustomTextStyle.kTextStyleF14.copyWith(
          fontWeight: FontWeight.bold,
          color: AppColors.black,
        ),
      ),
      subtitle: Text(
        dateTime,
        style: CustomTextStyle.kTextStyleF12.copyWith(
          color: AppColors.grey.shade500,
        ),
      ),
    );
  }
}
