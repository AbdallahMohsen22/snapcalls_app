import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/theme/app_colors.dart';
import 'package:snapcalls_app/core/theme/app_text_styles.dart';
import 'package:snapcalls_app/core/utils/dimensions.dart';

class SettingsItem extends StatelessWidget {
  const SettingsItem({
    required this.title,
    required this.icon,
    required this.onTap,
    this.isDestructive = false,
    super.key,
  });

  final String title;
  final IconData icon;
  final VoidCallback onTap;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    final accentColor = isDestructive
        ? AppColors.errorColor
        : AppColors.primaryColor;

    return Container(
      margin: EdgeInsets.only(bottom: Dimensions.p12.h),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: isDestructive
              ? AppColors.errorColor.withValues(alpha: 0.3)
              : AppColors.cardBorder,
        ),
        boxShadow: [
          BoxShadow(
            color: isDestructive
                ? AppColors.errorColor.withValues(alpha: 0.06)
                : AppColors.accentPurple.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(14.r),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14.r),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Dimensions.p16.w,
              vertical: Dimensions.p12.h,
            ),
            child: Row(
              children: [
                Container(
                  width: 40.r,
                  height: 40.r,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: accentColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: accentColor.withValues(alpha: 0.3),
                      width: 0.8,
                    ),
                  ),
                  child: Icon(icon, color: accentColor, size: 20.sp),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    title,
                    style: CustomTextStyle.kTextStyleF14.copyWith(
                      color: isDestructive
                          ? AppColors.errorColor
                          : AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.2,
                    ),
                  ),
                ),
                if (!isDestructive)
                  Icon(
                    context.isArabic
                        ? Icons.arrow_forward_ios_rounded
                        : Icons.arrow_forward_ios_rounded,
                    size: 14.sp,
                    color: AppColors.textMuted,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
