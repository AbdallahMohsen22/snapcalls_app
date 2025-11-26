import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/theme/app_colors.dart';
import 'package:snapcalls_app/core/theme/app_text_styles.dart';
import 'package:snapcalls_app/core/utils/dimensions.dart';
import 'package:snapcalls_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class SellerPhoneSection extends StatelessWidget {
  const SellerPhoneSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: AppColors.grey.shade100,
            blurRadius: 10.r,
          ),
        ],
        color: AppColors.primaryWhite,
        borderRadius: BorderRadius.circular(
          Dimensions.r10,
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: Dimensions.p15.w,
        vertical: Dimensions.p10.h,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            context.tr.seller_phone,
            style: CustomTextStyle.kTextStyleF14.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ),
          SvgPicture.asset(Assets.svgsPhone),
        ],
      ),
    );
  }
}
