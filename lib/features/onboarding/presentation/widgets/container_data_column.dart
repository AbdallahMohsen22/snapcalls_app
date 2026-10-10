import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:styled_text/styled_text.dart';

class ContainerDataColumn extends StatelessWidget {
  const ContainerDataColumn({
    required this.title,
    required this.nextBtn,
    required this.skipBtn,
    super.key,
  });
  final String title;
  final VoidCallback nextBtn;
  final VoidCallback skipBtn;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: context.queryWidth * 0.8),
          child: StyledText(
            text: title,
            style: CustomTextStyle.kTextStyleF25.copyWith(
              color: context.customColors.onPrimary,
            ),
            tags: {
              "a": StyledTextTag(
                style: CustomTextStyle.kTextStyleF25.copyWith(
                  color: context.customColors.onSecondary,
                ),
              ),
            },
          ),
        ),
        const Spacer(),
        continueRow(context, nextBtn, skipBtn),
      ],
    );
  }
}

Widget continueRow(BuildContext context, VoidCallback next, VoidCallback skip) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      TextButton(
        onPressed: skip,
        child: Text(
          S.of(context).skip,
          style: CustomTextStyle.kTextStyleF17.copyWith(
            color: context.customColors.onPrimaryVariant.withValues(alpha: 0.6),
          ),
        ),
      ),
      GestureDetector(
        onTap: next,
        child: Container(
          padding: EdgeInsetsDirectional.symmetric(
            horizontal: Dimensions.p16.w,
            vertical: Dimensions.p18.h,
          ),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.primaryWhite.withValues(alpha: 0.9),
                AppColors.primaryWhite.withValues(alpha: 0.6),
              ],
            ),
            borderRadius: const BorderRadius.all(
              Radius.circular(Dimensions.p20),
            ),
          ),
          child: Center(
            child: Text(
              S.of(context).next,
              style: CustomTextStyle.kTextStyleF17,
            ),
          ),
        ),
      ),
    ],
  );
}
