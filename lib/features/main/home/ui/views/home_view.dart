import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:snapcalls_app/features/main/home/data/models/category_model.dart';
import 'package:snapcalls_app/features/main/home/ui/widgets/carousel_service_widget.dart';
import 'package:snapcalls_app/features/main/home/ui/widgets/category_item.dart';
import 'package:snapcalls_app/features/main/home/ui/widgets/service_note_dialog.dart';
import 'package:snapcalls_app/features/main/home/ui/widgets/vehicle_details_dialog_first.dart';
import 'package:snapcalls_app/features/main/home/ui/widgets/vehicle_details_dialog_second.dart';
import 'package:snapcalls_app/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int selectedIndex = 0;

  static const List<String> tabKeys = [
    "all",
    "spare_parts",
    "maintenance_services",
    "emergency_services",
    "tires_wheels",
    "technician_services",
    "on_site_service",
  ];

  @override
  Widget build(BuildContext context) {
    final localizations = S.of(context);
    final categories = getCategories(context);
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            const CustomSliverAppBar(),
            SliverToBoxAdapter(
              child: Container(
                height: 50.h,
                margin: EdgeInsets.symmetric(vertical: 20.h),
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  itemCount: tabKeys.length,
                  separatorBuilder: (context, index) => SizedBox(width: 12.h),
                  itemBuilder: (context, index) {
                    final isSelected = selectedIndex == index;
                    final text = context.translateHomeTabs(
                      localizations,
                      tabKeys[index],
                    );

                    return Center(
                      child: InkWell(
                        // onTap: () {
                        //   setState(() => selectedIndex = index);
                        // },
                        ///
                        // onTap: () {
                        //   showDialog(
                        //     context: context,
                        //     builder: (context) => const VehicleDetailsDialogFirst(),
                        //   );
                        // },
                        ///
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (context) => const VehicleDetailsDialogSecond(),
                          );
                        },
                        ///
                        // onTap: () {
                        //   showDialog(
                        //     context: context,
                        //     builder: (context) => const ServiceNotesDialog(),
                        //   );
                        // },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.r),
                            color: isSelected
                                ? AppColors.primaryColor
                                : AppColors.primaryWhite,
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.primaryColor
                                  : AppColors.greyColor.withValues(alpha: 0.3),
                            ),
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: 20.w,
                            vertical: 12.h,
                          ),
                          child: Text(
                            text,
                            style: CustomTextStyle.kTextStyleF14.copyWith(
                              color: isSelected
                                  ? AppColors.primaryWhite
                                  : AppColors.black,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            SliverGrid.builder(
              itemCount: categories.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10.h,
                crossAxisSpacing: 0.w,
                childAspectRatio: 1.2,
              ),
              itemBuilder: (context, index) => GestureDetector(
                onTap: () {
                  context.pushNamed(
                    servicesPageRoute,
                    arguments: categories[index],
                  );
                },
                child: CategoryItem(
                  category: categories[index],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: hGap20,
            ),
            const SliverToBoxAdapter(
              child: CarouselServiceWidget(),
            ),
            SliverToBoxAdapter(
              child: hGap20,
            ),
          ],
        ),
      ),
    );
  }
}
