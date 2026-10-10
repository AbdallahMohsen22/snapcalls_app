import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/helpers/spacing.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_btn.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VehicleDetailsDialogSecond extends StatelessWidget {
  const VehicleDetailsDialogSecond({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      backgroundColor: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              'حدد بيانات مركبتك',
              textAlign: TextAlign.center,
              style: CustomTextStyle.kTextStyleF14.copyWith(
                color: AppColors.primaryColor,
                fontWeight: FontWeight.w700,
                fontSize: Dimensions.f16,
              ),
            ),
            hGap20,

            // Type of Vehicle Dropdown
            Text(
              'نوع الناقله',
              style: CustomTextStyle.kTextStyleF14.copyWith(
                color: AppColors.greyColor,
              ),
            ),
            hGap8,
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.greyColor),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: DropdownButton<String>(
                value: null,
                hint: Text(
                  'نوع الناقله',
                  style: CustomTextStyle.kTextStyleF14.copyWith(
                    color: AppColors.greyColor,
                  ),
                ),
                onChanged: (value) {},
                items: const [],
                underline: const SizedBox(),
                isExpanded: true,
                icon: const Icon(
                  Icons.keyboard_arrow_down,
                  color: AppColors.greyColor,
                ),
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  color: AppColors.greyColor,
                ),
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
            hGap15,

            // Brand Dropdown
            Text(
              'ناقلة عادية',
              style: CustomTextStyle.kTextStyleF14.copyWith(
                color: AppColors.greyColor,
              ),
            ),
            hGap8,
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.greyColor),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: DropdownButton<String>(
                value: null,
                hint: Text(
                  'ناقلة عادية',
                  style: CustomTextStyle.kTextStyleF14.copyWith(
                    color: AppColors.greyColor,
                  ),
                ),
                onChanged: (value) {},
                items: const [],
                underline: const SizedBox(),
                isExpanded: true,
                icon: const Icon(
                  Icons.keyboard_arrow_down,
                  color: AppColors.greyColor,
                ),
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  color: AppColors.greyColor,
                ),
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
            hGap15,

            // Model Dropdown
            Text(
              'ناقلة هايدروليك',
              style: CustomTextStyle.kTextStyleF14.copyWith(
                color: AppColors.greyColor,
              ),
            ),
            hGap8,
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.greyColor),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: DropdownButton<String>(
                value: null,
                hint: Text(
                  'ناقلة هايدروليك',
                  style: CustomTextStyle.kTextStyleF14.copyWith(
                    color: AppColors.greyColor,
                  ),
                ),
                onChanged: (value) {},
                items: const [],
                underline: const SizedBox(),
                isExpanded: true,
                icon: const Icon(
                  Icons.keyboard_arrow_down,
                  color: AppColors.greyColor,
                ),
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  color: AppColors.greyColor,
                ),
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
            hGap20,

            // Checkbox: "وجود عوائق تعيق سحب المركبة"
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    'وجود عوائق تعيق سحب المركبة',
                    style: CustomTextStyle.kTextStyleF14.copyWith(
                      color: AppColors.greyColor,
                    ),
                  ),
                ),
                Checkbox(
                  value: true,
                  onChanged: (val) {},
                  activeColor: AppColors.primaryColor,
                ),
              ],
            ),
            hGap15,

            // Conditional Field: نوع العائق (only shown if checkbox is checked)
            Text(
              'نوع العائق',
              style: CustomTextStyle.kTextStyleF14.copyWith(
                color: AppColors.greyColor,
                fontWeight: FontWeight.w500,
              ),
            ),
            hGap8,
            TextField(
              decoration: InputDecoration(
                hintText: 'نوع العائق',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(
                    color: AppColors.primaryColor,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
            ),
            hGap30,

            // Action Buttons Row
            Row(
              children: [
                Expanded(
                  child: CustomBtn(
                    label: "ارسال",
                    textStyle: CustomTextStyle.kTextStyleF14.copyWith(
                      color: AppColors.primaryWhite,
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),

                horizontalSpace(16),
                Expanded(
                  child: CustomButton(
                    stream: const Stream.empty(),
                    condition: true,
                    label: 'الغاء',
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
