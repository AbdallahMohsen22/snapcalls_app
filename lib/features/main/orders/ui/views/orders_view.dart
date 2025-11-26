import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:snapcalls_app/features/main/orders/ui/widgets/current_orders_list_view.dart';
import 'package:snapcalls_app/features/main/orders/ui/widgets/previous_orders_list_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrdersView extends StatelessWidget {
  const OrdersView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          body: NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) {
              return [
                const CustomSliverAppBar(),
                SliverToBoxAdapter(
                  child: TabBar(
                    dividerColor: Colors.transparent,
                    indicatorColor: Colors.transparent,
                    labelColor: AppColors.primaryColor,
                    unselectedLabelColor: AppColors.grey,
                    labelStyle: CustomTextStyle.kTextStyleF12.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    tabs: [
                      Tab(text: context.tr.current_orders),
                      Tab(text: context.tr.previous_orders),
                    ],
                  ),
                ),
              ];
            },
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: Dimensions.p16),
              child: Container(
                margin: const EdgeInsets.only(bottom: Dimensions.p16),
                padding: const EdgeInsets.symmetric(
                  horizontal: Dimensions.p8,
                  vertical: Dimensions.p16,
                ),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.primaryWhite,
                  borderRadius: BorderRadius.circular(10.r),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.grey.shade200,
                      blurRadius: 10.r,
                    ),
                  ],
                ),
                child: const TabBarView(
                  children: [
                    CurrentOrdersListView(),
                    PreviousOrdersListView(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
