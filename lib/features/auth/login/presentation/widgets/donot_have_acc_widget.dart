import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/generated/l10n.dart';
import 'package:styled_text/styled_text.dart';

class DoNotHaveAccWidget extends StatelessWidget {
  const DoNotHaveAccWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        StyledText(
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          text: S.of(context).dontHaveAnAccount,
          style: CustomTextStyle.kGreyTextStyle.copyWith(
            fontSize: 16.sp,
          ),
        ),
        wGap5,
        GestureDetector(
          onTap: () {
            context.pushNamed(registerPageRoute);
          },
          child: StyledText(
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            text: S.of(context).createNewAccount,
            style: CustomTextStyle.regularUnderLine.copyWith(
              fontSize: 16.sp,
            ),
          ),
        ),
      ],
    );
  }
}
