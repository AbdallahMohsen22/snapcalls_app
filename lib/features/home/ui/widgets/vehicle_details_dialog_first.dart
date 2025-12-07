import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/helpers/spacing.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_btn.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class VehicleDetailsDialogFirst extends StatelessWidget {
  const VehicleDetailsDialogFirst({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.r),
      ),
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

            // Type of Vehicle
            Text(
              'نوع المركبة',
              style: CustomTextStyle.kTextStyleF14.copyWith(
                color: AppColors.greyColor,
              ),
            ),
            hGap8,
            CustomFormField(
              stream: const Stream.empty(),
              onChanged: (name) {},
              label: 'نوع المركبة',
              keyboardType: TextInputType.name,
              nextAction: TextInputAction.next,
            ),
            hGap20,

            // Vehicle Model
            Text(
              'لوحة المركبة',
              style: CustomTextStyle.kTextStyleF14.copyWith(
                color: AppColors.greyColor,
              ),
            ),
            hGap8,
            CustomFormField(
              stream: const Stream.empty(),
              onChanged: (name) {},
              label: 'لوحة المركبة',
              keyboardType: TextInputType.name,
              nextAction: TextInputAction.next,
            ),

            hGap30,

            // Location Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                ),
                label: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'تحديد الموقع',
                      style: CustomTextStyle.kTextStyleF14.copyWith(
                        color: AppColors.primaryWhite,
                      ),
                    ),
                    horizontalSpace(5),
                    SvgPicture.asset(
                      "assets/svgs/location.svg",
                      color: AppColors.primaryWhite,
                      width: 25.w,
                      height: 25.h,
                    ),
                  ],
                ),
              ),
            ),
            hGap20,

            // Action Buttons Row
            Row(
              children: [
                Expanded(
                  child: CustomBtn(
                    label: 'تأكيد',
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
