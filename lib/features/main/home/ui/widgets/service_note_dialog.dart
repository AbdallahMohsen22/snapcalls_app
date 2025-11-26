import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/helpers/spacing.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_btn.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ServiceNotesDialog extends StatelessWidget {
  const ServiceNotesDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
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
            hGap15,

            // Subtitle
            Text(
              'اكتب الخدمة المطلوبة',
              style: CustomTextStyle.kTextStyleF14.copyWith(
                color: AppColors.greyColor,
              ),
            ),
            hGap10,

            // Large Text Input Field
            CustomFormField(
              maxLines: 5,
              stream: const Stream.empty(),
              onChanged: (name) {},
              label: '-',
              keyboardType: TextInputType.name,
              nextAction: TextInputAction.next,
            ),
            hGap30,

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
                    onPressed: () {
                      Navigator.pop(context);
                    },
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