import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/shared/widgets/gaps.dart';
import 'package:snapcalls_app/core/theme/app_colors.dart';
import 'package:snapcalls_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BuyerInformationSection extends StatelessWidget {
  const BuyerInformationSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.grey.shade100,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr.buyer_information,
            style: CustomTextStyle.kTextStyleF14.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ),
          hGap15,
          Text(
            context.tr.full_name,
            style: CustomTextStyle.kTextStyleF12.copyWith(
              color: AppColors.grey.shade500,
              fontWeight: FontWeight.w400,
            ),
          ),
          hGap15,
          Text(
            'عبد الله سمير احمد',
            style: CustomTextStyle.kTextStyleF12.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
