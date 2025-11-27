import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_btn.dart';
import 'package:snapcalls_app/features/auth/login/ui/widgets/donot_have_acc_widget.dart';
import 'package:snapcalls_app/gen/assets.gen.dart';
import 'package:snapcalls_app/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/shared/widgets/gaps.dart';
import 'package:styled_text/styled_text.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final source = args?["source"] as String? ?? "normal";

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              // hGap60,
              // Center(
              //   child: Image.asset(
              //     AppImages.images.appIconAndroid.path,
              //     height: 121,
              //     width: 105,
              //   ),
              // ),
              hGap60,
              StyledText(
                textAlign: TextAlign.center,
                text: S.of(context).login,
                style: CustomTextStyle.kBlack700BoldTextStyle,
                tags: {
                  "a": StyledTextTag(
                    style: CustomTextStyle.kTextStyleF25.copyWith(
                      color: context.customColors.onSecondary,
                    ),
                  ),
                },
              ),
              hGap60,

              Row(
                children: [
                  StyledText(
                    text: S.of(context).email_or_phone,
                    style: CustomTextStyle.k500MediumF12,
                  ),
                ],
              ),
              hGap5,
              CustomFormField(
                stream: const Stream.empty(),
                keyboardType: TextInputType.emailAddress,
                hint: S.of(context).email_or_phone,
                onChanged: (v){},
              ),

              const Spacer(),

              CustomBtn(
                label: S.of(context).login,
                textStyle:  CustomTextStyle.k500MediumF20.copyWith(
                  color: AppColors.onPrimary,),
                onPressed: () {
                  Navigator.of(context).pushReplacementNamed(
                    loginPageRoute,
                    arguments: {"source": "onboarding"},
                  );
                },
              ),
              hGap20,
              const DoNotHaveAccWidget(),
              hGap20,
            ],
          ),
        ),
      ),
    );
  }
}
