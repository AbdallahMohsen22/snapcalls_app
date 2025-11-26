import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:snapcalls_app/features/cart/data/models/cart_model.dart';
import 'package:snapcalls_app/features/cart/ui/widgets/cart_item.dart';
import 'package:snapcalls_app/features/main/home/ui/widgets/carousel_service_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CartView extends StatefulWidget {
  const CartView({super.key});

  @override
  State<CartView> createState() => _CartViewState();
}

class _CartViewState extends State<CartView> {
  final List<CartModel> items = cartItems;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            const CustomSliverAppBar(),
            SliverToBoxAdapter(child: hGap30),
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: Dimensions.p16.w),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final item = items[index];
                    return CartItem(
                      item: item,
                    );
                  },
                  childCount: items.length,
                ),
              ),
            ),
            SliverToBoxAdapter(child: hGap15),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: Dimensions.p16.w),
                child: ElevatedButton(
                  onPressed: () {
                    context.pushNamed(firstBookingPageRoute);
                  },
                  child: Text(
                    context.tr.confirm_order,
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(child: hGap30),
            const SliverToBoxAdapter(
              child: CarouselServiceWidget(),
            ),
            SliverToBoxAdapter(child: hGap30),
          ],
        ),
      ),
    );
  }
}
