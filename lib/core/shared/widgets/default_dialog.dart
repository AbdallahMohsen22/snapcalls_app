import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DefaultAlertDialog extends StatelessWidget {
  const DefaultAlertDialog({
    required this.btn1,
    required this.btn2,
    required this.title,
    super.key,
    this.onPressed1,
    this.onPressed2,
  });
  final String title;
  final String btn1;
  final String btn2;
  final VoidCallback? onPressed1;
  final VoidCallback? onPressed2;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(10.r),
      ),
      insetPadding: EdgeInsets.symmetric(horizontal: 10.w),
      backgroundColor: AppColors.primaryWhite,
      content: Text(
        S.of(context).are_you_sure_exit,
        style: CustomTextStyle.kTextStyleF14.copyWith(
          color: context.customColors.black,
          fontWeight: FontWeight.w500,
        ),
        textAlign: TextAlign.center,
      ),
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Flexible(
              child: ElevatedButton(
                onPressed: onPressed1,
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  side: const BorderSide(color: AppColors.errorColor),
                  backgroundColor: AppColors.primaryWhite,
                  foregroundColor: AppColors.errorColor,
                ),
                child: Text(
                  btn1,
                  style: CustomTextStyle.kTextStyleF14.copyWith(
                    color: AppColors.errorColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            wGap10,
            Flexible(
              child: ElevatedButton(
                onPressed: onPressed2,
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  side: const BorderSide(color: AppColors.successColor),
                  backgroundColor: AppColors.successColor,
                  foregroundColor: AppColors.primaryWhite,
                ),
                child: Text(
                  btn2,
                  style: CustomTextStyle.kTextStyleF14.copyWith(
                    color: AppColors.primaryWhite,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
