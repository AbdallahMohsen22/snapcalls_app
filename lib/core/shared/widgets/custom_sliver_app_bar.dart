import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_search_text_field.dart';
import 'package:snapcalls_app/cubits/location_cubit/location_cubit.dart';
import 'package:snapcalls_app/cubits/location_cubit/location_state.dart';
import 'package:snapcalls_app/generated/assets.dart';
import 'package:snapcalls_app/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomSliverAppBar extends StatelessWidget {
  const CustomSliverAppBar({
    this.currentTab,
    super.key,
  });

  final Tabs? currentTab;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      automaticallyImplyLeading: false,
      expandedHeight: showSearchTextField(currentTab ?? Tabs.settings)
          ? 120.h
          : 70.h,
      backgroundColor: Colors.white,
      elevation: 1,
      title: Row(
        children: [
          SvgPicture.asset(
            Assets.svgsLocation,
            colorFilter: const ColorFilter.mode(
              AppColors.primaryColor,
              BlendMode.srcIn,
            ),
          ),
          wGap8,
          BlocBuilder<LocationCubit, LocationState>(
            builder: (context, state) {
              if (state is LocationLoading) {
                return Text(
                  S.of(context).loading,
                  style: CustomTextStyle.kTextStyleF12,
                );
              } else if (state is LocationError) {
                return Text(
                  S.of(context).error,
                  style: CustomTextStyle.kTextStyleF12,
                );
              } else if (state is LocationLoaded) {
                return Text(
                  state.location,
                  style: CustomTextStyle.kTextStyleF12,
                );
              }
              return Text(
                S.of(context).un_known,
                style: CustomTextStyle.kTextStyleF12,
              );
            },
          ),
        ],
      ),
      actions: [
        Padding(
          padding: EdgeInsets.all(8.r),
          child: Row(
            children: [
              GestureDetector(
                onTap: () {
                  context.pushNamed(cartPageRoute);
                },
                child: SvgPicture.asset(
                  Assets.svgsCart,
                  colorFilter: const ColorFilter.mode(
                    AppColors.primaryColor,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              wGap10,
              Container(
                height: 27.h,
                padding: EdgeInsets.symmetric(horizontal: 6.w),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppColors.greyColor.withValues(alpha: 0.5),
                  ),
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      Assets.svgsWallet,
                      height: 16.h,
                      width: 22.w,
                      colorFilter: const ColorFilter.mode(
                        AppColors.greyColor,
                        BlendMode.srcIn,
                      ),
                    ),
                    wGap8,
                    Text(
                      '0.00',
                      style: CustomTextStyle.kTextStyleF10.copyWith(
                        color: AppColors.greyColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    wGap8,
                    SvgPicture.asset(
                      Assets.svgsRiyal,
                      height: 16.h,
                      width: 14.w,
                      colorFilter: const ColorFilter.mode(
                        AppColors.greyColor,
                        BlendMode.srcIn,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
      flexibleSpace: showSearchTextField(currentTab ?? Tabs.settings)
          ? FlexibleSpaceBar(
              background: Padding(
                padding: EdgeInsets.only(top: 60.h),
                child: const CustomSearchTextField(),
              ),
            )
          : null,
    );
  }
}
