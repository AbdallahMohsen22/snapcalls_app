import 'package:snapcalls_app/core/shared/widgets/gaps.dart';
import 'package:snapcalls_app/core/theme/app_colors.dart';
import 'package:snapcalls_app/core/theme/app_text_styles.dart';
import 'package:snapcalls_app/features/store/data/store_item_model.dart';
import 'package:snapcalls_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class StoreItem extends StatefulWidget {
  const StoreItem({required this.item, super.key});

  final StoreItemModel item;

  @override
  State<StoreItem> createState() => _StoreItemState();
}

class _StoreItemState extends State<StoreItem> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.w),
      decoration: BoxDecoration(
        color: AppColors.primaryWhite,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: AppColors.greyColor.withValues(alpha: 0.1),
          width: 1.w,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            widget.item.image,
            width: double.infinity,
            height: 80.w,
            fit: BoxFit.fill,
          ),
          SizedBox(height: 20.h),
          Text(
            widget.item.name,
            style: CustomTextStyle.kTextStyleF12.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
          hGap20,
          Row(
            children: [
              wGap8,
              Text(
                widget.item.price.toString(),
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              wGap8,
              SvgPicture.asset(Assets.svgsRiyal),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  setState(() {
                    widget.item.isFavourite = !widget.item.isFavourite;
                  });
                },
                child: SvgPicture.asset(
                  widget.item.isFavourite
                      ? Assets.svgsActiveHeart
                      : Assets.svgsInactiveHeart,
                  width: 25.w,
                  height: 20.h,
                  colorFilter: ColorFilter.mode(
                    widget.item.isFavourite
                        ? AppColors.primaryColor
                        : AppColors.greyColor,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              wGap8,
            ],
          ),
        ],
      ),
    );
  }
}
