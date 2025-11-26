
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:snapcalls_app/core/shared/widgets/gaps.dart';
import 'package:snapcalls_app/features/main/home/ui/widgets/carousel_service_widget.dart';
import 'package:snapcalls_app/features/main/store/data/store_item_model.dart';
import 'package:snapcalls_app/features/main/store/ui/widgets/store_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StoreView extends StatelessWidget {
  const StoreView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const CustomSliverAppBar(),
          SliverToBoxAdapter(child: hGap20),
          SliverGrid.builder(
            itemCount: storeItems.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10.h,
              crossAxisSpacing: 0.w,
            ),
            itemBuilder: (context, index) {
              final item = storeItems[index];
              return GestureDetector(
                onTap: () {

                },
                child: StoreItem(item: item),
              );
            },
          ),
          SliverToBoxAdapter(child: hGap20),
          const SliverToBoxAdapter(
            child: CarouselServiceWidget(),
          ),
          SliverToBoxAdapter(child: hGap30),
        ],
      ),
    );
  }
}
