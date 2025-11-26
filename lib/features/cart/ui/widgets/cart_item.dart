import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/features/cart/data/models/cart_model.dart';
import 'package:snapcalls_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CartItem extends StatefulWidget {
  const CartItem({
    required this.item,
    super.key,
  });

  final CartModel item;

  @override
  State<CartItem> createState() => _CartItemState();
}

class _CartItemState extends State<CartItem> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // context.pushNamed(
        //   Routes.details,
        //   arguments: DetailsArgs(
        //     cartItem: widget.item,
        //   ),
        // );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: AppColors.greyColor.withValues(alpha: 0.2),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    widget.item.imageUrl ?? "",
                    width: double.infinity,
                    fit: BoxFit.fill,
                  ),
                  hGap8,
                  Row(
                    children: [
                      wGap8,
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          widget.item.name,
                          style: CustomTextStyle.kTextStyleF12.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppColors.black,
                          ),
                          textAlign: TextAlign.right,
                        ),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () {
                          widget.item.isFavorite = !widget.item.isFavorite;
                          setState(() {});
                        },
                        child: Container(
                          padding: EdgeInsets.all(4.w),
                          child: widget.item.isFavorite
                              ? SvgPicture.asset(
                                  Assets.svgsActiveHeart,
                                  height: 24.h,
                                  width: 24.w,
                                  colorFilter: const ColorFilter.mode(
                                    AppColors.primaryColor,
                                    BlendMode.srcIn,
                                  ),
                                )
                              : SvgPicture.asset(
                                  Assets.svgsInactiveHeart,
                                  height: 24.h,
                                  width: 24.w,
                                  colorFilter: ColorFilter.mode(
                                    AppColors.greyColor.withValues(alpha: 0.5),
                                    BlendMode.srcIn,
                                  ),
                                ),
                        ),
                      ),
                      wGap5,
                    ],
                  ),
                  SizedBox(height: 15.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          wGap8,
                          Text(
                            "${widget.item.price.toInt()}",
                            style: CustomTextStyle.kTextStyleF16.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryColor,
                            ),
                          ),
                          wGap8,
                          SvgPicture.asset(
                            Assets.svgsRiyal,
                            height: 16.h,
                            width: 16.w,
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              if (widget.item.quantity > 0) {
                                widget.item.quantity--;
                                setState(() {});
                              }
                            },
                            child: Container(
                              width: 32.w,
                              height: 32.w,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8.r),
                                border: Border.all(
                                  color: AppColors.primaryColor,
                                  width: 1.5,
                                ),
                              ),
                              child: Icon(
                                Icons.remove,
                                size: 16.sp,
                                color: AppColors.primaryColor,
                              ),
                            ),
                          ),
                          Container(
                            width: 40.w,
                            alignment: Alignment.center,
                            child: Text(
                              "${widget.item.quantity}",
                              style: CustomTextStyle.kTextStyleF14.copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppColors.greyColor,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              widget.item.quantity++;
                              setState(() {});
                            },
                            child: Container(
                              width: 32.w,
                              height: 32.w,
                              decoration: BoxDecoration(
                                color: AppColors.primaryColor,
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: Icon(
                                Icons.add,
                                size: 16.sp,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          wGap8,
                        ],
                      ),
                    ],
                  ),
                  hGap15,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
