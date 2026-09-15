import 'package:snapcalls_app/core/shared/widgets/gaps.dart';
import 'package:snapcalls_app/core/theme/app_colors.dart';
import 'package:snapcalls_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ExperienceOption extends StatelessWidget {
  const ExperienceOption({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final String label;
  final FaIconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? AppColors.primaryWhite : AppColors.primaryColor;
    final bgColor = isSelected ? AppColors.primaryColor : Colors.transparent;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10.r),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 15.h),
        decoration: BoxDecoration(
          color: bgColor,
          border: Border.all(color: AppColors.primaryColor),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: CustomTextStyle.kTextStyleF14.copyWith(
                fontWeight: FontWeight.w400,
                color: color,
              ),
            ),
            wGap10,
            FaIcon(icon, color: color),
          ],
        ),
      ),
    );
  }
}
