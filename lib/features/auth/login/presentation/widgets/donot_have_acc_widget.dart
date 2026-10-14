import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/generated/l10n.dart';
import 'package:styled_text/styled_text.dart';

class DoNotHaveAccWidget extends StatelessWidget {
  const DoNotHaveAccWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          StyledText(
            textAlign: TextAlign.center,
            text: S.of(context).dontHaveAnAccount,
            style: CustomTextStyle.kGreyTextStyle.copyWith(fontSize: 14.sp),
          ),
          wGap5,
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              context.pushNamed(registerPageRoute);
            },
            child: StyledText(
              textAlign: TextAlign.center,
              text: S.of(context).createNewAccount,
              style: CustomTextStyle.regularUnderLine.copyWith(fontSize: 14.sp),
            ),
          ),
        ],
      ),
    );
  }
}
