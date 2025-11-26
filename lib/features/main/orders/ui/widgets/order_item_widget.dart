import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/features/main/orders/data/order_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qr_flutter/qr_flutter.dart';

class OrderItemWidget extends StatelessWidget {
  const OrderItemWidget({required this.order, super.key});

  final OrderModel order;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: AppColors.primaryColor.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order.address,
                      style: CustomTextStyle.kTextStyleF12.copyWith(
                        fontWeight: FontWeight.w400,
                        color: AppColors.primaryColor,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    hGap8,
                    Text(
                      "${context.tr.order_code}\t${order.orderCode}",
                      style: CustomTextStyle.kTextStyleF10.copyWith(
                        fontWeight: FontWeight.w400,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
              wGap8,
              QrImageView(
                data: order.qrData,
                size: 70.sp,
              ),
            ],
          ),
          hGap15,
          SizedBox(
            height: 50.h,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                side: BorderSide(
                  color: order.isCurrent
                      ? AppColors.primaryColor
                      : AppColors.grey.shade400,
                ),
                backgroundColor: order.isCurrent
                    ? AppColors.primaryColor
                    : AppColors.grey.shade400,
              ),
              onPressed: () {
                context.pushNamed(orderDetailsPageRoute, arguments: order);
              },
              child: Text(
                context.tr.order_details,
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  fontWeight: FontWeight.w400,
                  color: AppColors.primaryWhite,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
