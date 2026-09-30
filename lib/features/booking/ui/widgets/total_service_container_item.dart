import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/shared/widgets/gaps.dart';
import 'package:snapcalls_app/core/theme/app_colors.dart';
import 'package:snapcalls_app/core/theme/app_text_styles.dart';
import 'package:snapcalls_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class TotalServiceContainerItem extends StatelessWidget {
  const TotalServiceContainerItem({
    required this.serviceTitle,
    required this.serviceValue,
    super.key,
  });
  final String serviceTitle;
  final String serviceValue;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          serviceTitle,
          style: CustomTextStyle.kTextStyleF12.copyWith(
            fontWeight: FontWeight.w400,
            color: AppColors.grey.shade500,
          ),
        ),
        hGap10,
        Row(
          children: [
            Text(
              serviceValue,
              style: CustomTextStyle.kTextStyleF12.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
            wGap10,
            if (serviceTitle == context.tr.payment_method)
              const SizedBox.shrink()
            else
              SvgPicture.asset(
                Assets.svgsRiyal,
                colorFilter: const ColorFilter.mode(
                  AppColors.textPrimary,
                  BlendMode.srcIn,
                ),
              ),
          ],
        ),
      ],
    );
  }
}
