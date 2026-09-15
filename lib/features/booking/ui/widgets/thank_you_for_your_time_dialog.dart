import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ThanksForYourTimeDialog extends StatelessWidget {
  const ThanksForYourTimeDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AppDialog(
      title: context.tr.thanks_for_time,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: CircleAvatar(
              backgroundColor: AppColors.grey.shade50,
              radius: 80.r,
              child: Padding(
                padding: EdgeInsets.all(24.r),
                child: SvgPicture.asset(Assets.svgsCelebrate),
              ),
            ),
          ),
          SizedBox(height: 24.h),
          Tooltip(
            message: context.tr.come_back,
            child: ElevatedButton(
              onPressed: () => context.pushNamedAndRemoveUntil(
                bottomNavBarPageRoute,
                predicate: (route) => false,
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                foregroundColor: AppColors.primaryWhite,
                elevation: 0,
                padding: EdgeInsets.symmetric(vertical: 13.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(Dimensions.r12),
                ),
              ),
              child: Text(
                context.tr.come_back,
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  color: AppColors.primaryWhite,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
