import 'package:snapcalls_app/core/core.dart';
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
    return AppDialog(
      showCloseButton: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Icon(
            Icons.help_outline_rounded,
            color: AppColors.primaryColor,
            size: 36.r,
          ),
          SizedBox(height: 12.h),
          Text(
            title,
            style: CustomTextStyle.kTextStyleF14.copyWith(
              color: context.customColors.black,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20.h),
          Row(
            children: [
              Expanded(
                child: Tooltip(
                  message: btn1,
                  child: OutlinedButton(
                    onPressed: onPressed1,
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.errorColor),
                      foregroundColor: AppColors.errorColor,
                      padding: EdgeInsets.symmetric(vertical: 13.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(Dimensions.r12),
                      ),
                    ),
                    child: Text(
                      btn1,
                      style: CustomTextStyle.kTextStyleF14.copyWith(
                        color: AppColors.errorColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Tooltip(
                  message: btn2,
                  child: ElevatedButton(
                    onPressed: onPressed2,
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: AppColors.successColor,
                      foregroundColor: AppColors.primaryWhite,
                      padding: EdgeInsets.symmetric(vertical: 13.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(Dimensions.r12),
                      ),
                    ),
                    child: Text(
                      btn2,
                      style: CustomTextStyle.kTextStyleF14.copyWith(
                        color: AppColors.primaryWhite,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
