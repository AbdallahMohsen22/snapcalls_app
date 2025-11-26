import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:snapcalls_app/features/main/orders/data/order_model.dart';
import 'package:snapcalls_app/features/order_details/ui/widgets/order_tracking_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderDetailsView extends StatelessWidget {
  const OrderDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final order = ModalRoute.of(context)!.settings.arguments! as OrderModel;
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            const CustomSliverAppBar(),
            SliverToBoxAdapter(child: hGap15),
            SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.all(Dimensions.p16),
                margin: const EdgeInsets.symmetric(
                  horizontal: Dimensions.p16,
                  vertical: Dimensions.p24,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primaryWhite,
                  borderRadius: BorderRadius.circular(Dimensions.r12),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.greyColor,
                      blurRadius: 10.r,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          context.tr.track_order,
                          style: CustomTextStyle.kTextStyleF14.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          order.orderCode,
                          style: CustomTextStyle.kTextStyleF14.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    Divider(
                      height: 40.h,
                      thickness: 1.r,
                      color: AppColors.grey.shade300,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(context.tr.quantity),
                        Text(
                          '${context.tr.total}:\t ${order.quantity}',
                          style: CustomTextStyle.kTextStyleF12.copyWith(
                            fontWeight: FontWeight.w500,
                            color: AppColors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                    hGap15,
                    Text(
                      '21-9-2025',
                      style: CustomTextStyle.kTextStyleF12.copyWith(
                        fontWeight: FontWeight.w400,
                        color: AppColors.grey.shade500,
                      ),
                    ),
                    hGap20,
                    const OrderTrackingItem(
                      title: "تم قبول توصيل الطلب",
                      dateTime: "2025-9-21 , 11:50 ص",
                      isCompleted: true,
                    ),
                    const OrderTrackingItem(
                      title: "جاري تجهيز الطلب",
                      dateTime: "2025-9-21 , 11:50 ص",
                      isCompleted: true,
                    ),
                    const OrderTrackingItem(
                      title: "طلبك جاهز للتوصيل",
                      dateTime: "2025-9-21 , 11:50 ص",
                      isCompleted: true,
                    ),
                    const OrderTrackingItem(
                      title: "تم توصيل الطلب",
                      dateTime: "2025-9-21 , 11:50 ص",
                      isCompleted: true,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
