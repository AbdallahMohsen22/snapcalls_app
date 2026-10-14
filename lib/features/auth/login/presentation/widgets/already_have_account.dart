import 'package:flutter/material.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/generated/l10n.dart';
import 'package:styled_text/styled_text.dart';

class AlreadyHaveAccount extends StatelessWidget {
  const AlreadyHaveAccount({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        StyledText(
          textAlign: TextAlign.center,
          text: S.of(context).alreadyHaveAnAccount,
          style: CustomTextStyle.kGreyTextStyle,
        ),
        wGap5,
        GestureDetector(
          onTap: () {
            context.pushNamed(loginPageRoute);
          },
          child: StyledText(
            textAlign: TextAlign.center,
            text: S.of(context).login,
            style: CustomTextStyle.regularUnderLine,
          ),
        ),
      ],
    );
  }
}
