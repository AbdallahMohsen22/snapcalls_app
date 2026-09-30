import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:snapcalls_app/core/theme/app_colors.dart';
import 'package:snapcalls_app/cubits/terms_and_conditions_cubit/terms_and_conditions_cubit.dart';
import 'package:snapcalls_app/cubits/terms_and_conditions_cubit/terms_and_conditions_state.dart';

class TermsAndConditionsView extends StatelessWidget {
  const TermsAndConditionsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<TermsAndConditionsCubit, TermsAndConditionsState>(
          builder: (context, state) {
            final isArabic = context.isArabic;
            final data = state.maybeWhen(
              success: (data) => data,
              orElse: () => null,
            );

            return Skeletonizer(
              enabled: state.maybeMap(
                loading: (_) => true,
                orElse: () => false,
              ),
              child: CustomScrollView(
                slivers: [
                  const CustomSliverAppBar(),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Row(
                        children: [
                          Column(
                            children: [
                              SizedBox(height: 20.h),
                              Text(
                                context.tr.terms_and_conditions,
                                style: TextStyle(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primaryColor,
                                ),
                              ),
                              SizedBox(height: 20.h),
                              Text(
                                isArabic
                                    ? (data?.contentAr ?? context.tr.loading)
                                    : (data?.contentEn ?? context.tr.loading),
                                textAlign: isArabic
                                    ? TextAlign.right
                                    : TextAlign.left,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: AppColors.textPrimary,
                                  height: 1.5,
                                ),
                              ),
                              SizedBox(height: 40.h),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
