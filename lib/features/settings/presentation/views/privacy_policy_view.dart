import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:snapcalls_app/cubits/privacy_policy_cubit/privacy_policy_cubit.dart';
import 'package:snapcalls_app/cubits/privacy_policy_cubit/privacy_policy_state.dart';
import 'package:snapcalls_app/cubits/language_cubit/language_cubit.dart';

class PrivacyPolicyView extends StatelessWidget {
  const PrivacyPolicyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            const CustomSliverAppBar(),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: BlocBuilder<PrivacyPolicyCubit, PrivacyPolicyState>(
                  builder: (context, state) {
                    return state.maybeWhen(
                      loading: () => Column(
                        children: [
                          SizedBox(height: 100.h),
                          const Center(
                            child: CircularProgressIndicator(),
                          ),
                        ],
                      ),
                      error: (message) => Column(
                        children: [
                          SizedBox(height: 100.h),
                          Center(
                            child: Text(
                              message,
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: AppColors.errorColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      success: (data) {
                        final lang = context
                            .read<LanguageCubit>()
                            .state
                            .locale
                            .languageCode;
                        final String? content = lang == "ar"
                            ? data.contentAr
                            : data.contentEn;
                        final String title = context.tr.privacy_policy;

                        return Column(
                          children: [
                            SizedBox(height: 20.h),
                            Text(
                              title,
                              style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primaryColor,
                              ),
                            ),
                            SizedBox(height: 20.h),
                            Text(
                              content ?? "",
                              textAlign: lang == "ar"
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
                        );
                      },
                      orElse: () => const SizedBox.shrink(),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
