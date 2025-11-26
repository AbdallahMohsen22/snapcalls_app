import 'package:snapcalls_app/core/theme/app_colors.dart';
import 'package:snapcalls_app/core/utils/dimensions.dart';
import 'package:snapcalls_app/generated/assets.dart';
import 'package:snapcalls_app/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomSearchTextField extends StatelessWidget
    implements PreferredSizeWidget {
  const CustomSearchTextField({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Dimensions.p16),
      child: TextField(
        decoration: InputDecoration(
          fillColor: AppColors.greyColor.withValues(alpha: 0.1),
          border: const OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.greyColor),
          ),
          prefixIcon: Padding(
            padding: EdgeInsets.all(12.r),
            child: SvgPicture.asset(
              Assets.svgsSearch,
              height: 20.h,
              width: 20.w,
              colorFilter: ColorFilter.mode(
                AppColors.greyColor.withValues(alpha: 0.7),
                BlendMode.srcIn,
              ),
            ),
          ),
          hintText: S.of(context).search,
          hintStyle: TextStyle(
            color: AppColors.greyColor.withValues(alpha: 0.7),
            fontSize: Dimensions.f12,
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(40.h);
}
