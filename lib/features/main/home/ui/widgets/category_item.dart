import 'package:snapcalls_app/core/theme/app_colors.dart';
import 'package:snapcalls_app/core/theme/app_text_styles.dart';
import 'package:snapcalls_app/features/main/home/data/models/category_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({required this.category, super.key});

  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.w),
      decoration: BoxDecoration(
        color: AppColors.primaryWhite,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: AppColors.greyColor.withValues(alpha: 0.1),
          width: 1.w,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            category.image,
            width: double.infinity,
            height: 80.w,
            fit: BoxFit.fill,
          ),
          SizedBox(height: 30.h),
          Text(
            category.name,
            style: CustomTextStyle.kTextStyleF12.copyWith(
              color: AppColors.black,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
