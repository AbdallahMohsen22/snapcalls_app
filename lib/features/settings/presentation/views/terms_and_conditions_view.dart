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
            final serverContent = isArabic
                ? data?.contentAr?.trim()
                : data?.contentEn?.trim();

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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SizedBox(height: 16.h),
                          Center(
                            child: Text(
                              context.tr.terms_and_conditions,
                              style: TextStyle(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primaryColor,
                              ),
                            ),
                          ),
                          SizedBox(height: 16.h),
                          // Apple Guideline 1.2 UGC Zero-Tolerance Callout
                          Container(
                            padding: EdgeInsets.all(14.r),
                            decoration: BoxDecoration(
                              color: AppColors.cardElevated,
                              borderRadius: BorderRadius.circular(16.r),
                              border: Border.all(
                                color: AppColors.accentCyan.withValues(
                                  alpha: 0.35,
                                ),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.gavel_rounded,
                                      color: AppColors.accentCyan,
                                      size: 20.r,
                                    ),
                                    SizedBox(width: 8.w),
                                    Expanded(
                                      child: Text(
                                        context.tr.ugcPolicyTitle,
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.textPrimary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 8.h),
                                Text(
                                  context.tr.ugcPolicySummary,
                                  style: TextStyle(
                                    fontSize: 13.sp,
                                    color: AppColors.textSecondary,
                                    height: 1.45,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 18.h),
                          // Specific EULA Rules Section
                          Container(
                            padding: EdgeInsets.all(14.r),
                            decoration: BoxDecoration(
                              color: AppColors.card,
                              borderRadius: BorderRadius.circular(16.r),
                              border: Border.all(color: AppColors.cardBorder),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  context.tr.termsOfUseEulaSection,
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.accentCyan,
                                  ),
                                ),
                                SizedBox(height: 10.h),
                                Text(
                                  context.tr.termsZeroToleranceRule,
                                  style: TextStyle(
                                    fontSize: 13.sp,
                                    color: AppColors.textPrimary,
                                    height: 1.55,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          /*if (serverContent != null &&
                              serverContent.isNotEmpty) ...[
                            SizedBox(height: 20.h),
                            Text(
                              serverContent,
                              textAlign: isArabic
                                  ? TextAlign.right
                                  : TextAlign.left,
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: AppColors.textSecondary,
                                height: 1.6,
                              ),
                            ),
                          ],*/
                          SizedBox(height: 40.h),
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
