import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:snapcalls_app/core/shared/widgets/gaps.dart';
import 'package:snapcalls_app/core/theme/app_colors.dart';
import 'package:snapcalls_app/core/theme/app_text_styles.dart';
import 'package:snapcalls_app/core/utils/dimensions.dart';
import 'package:snapcalls_app/features/main/settings/data/models/setting_option_model.dart';
import 'package:snapcalls_app/features/main/settings/presentation/widgets/settings_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final options = getSettingsOptions(context);
    return SafeArea(
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            const CustomSliverAppBar(),

            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: Dimensions.p16.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "احمد عبد الرحمن",
                      style: CustomTextStyle.kTextStyleF20.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    hGap8,
                    Text(
                      "مدير الموارد البشرية",
                      style: CustomTextStyle.kTextStyleF16.copyWith(
                        color: AppColors.primaryColor,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    hGap35,
                    ...options.map(
                      (e) => SettingsItem(
                        title: e.title,
                        onTap: e.onTap,
                      ),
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
