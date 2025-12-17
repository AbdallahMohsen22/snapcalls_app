import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_btn.dart';
import 'package:snapcalls_app/features/auth/login/presentation/widgets/donot_have_acc_widget.dart';
import 'package:snapcalls_app/generated/l10n.dart';
import 'package:styled_text/tags/styled_text_tag.dart';
import 'package:styled_text/widgets/styled_text.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [

              hGap60,
              StyledText(
                textAlign: TextAlign.center,
                text: S.of(context).createNewAccount,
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

              /// Name
              Row(
                children: [
                  StyledText(
                    text: S.of(context).name,
                    style: CustomTextStyle.k500MediumF12,
                  ),
                ],
              ),
              hGap5,
              CustomFormField(
                stream: const Stream.empty(),
                keyboardType: TextInputType.name,
                hint: S.of(context).full_name,
                onChanged: (v){},
              ),

              hGap15,

              /// Email
              Row(
                children: [
                  StyledText(
                    text: S.of(context).email,
                    style: CustomTextStyle.k500MediumF12,
                  ),
                ],
              ),
              hGap5,
              CustomFormField(
                stream: const Stream.empty(),
                keyboardType: TextInputType.emailAddress,
                hint: S.of(context).email,
                onChanged: (v){},
              ),

              hGap15,

              /// Phone
              Row(
                children: [
                  StyledText(
                    text: S.of(context).phone,
                    style: CustomTextStyle.k500MediumF12,
                  ),
                ],
              ),
              hGap5,
              CustomFormField(
                stream: const Stream.empty(),
                keyboardType: TextInputType.phone,
                hint: S.of(context).phoneNumber,
                onChanged: (v){},
              ),

              hGap15,

              /// Password
              Row(
                children: [
                  StyledText(
                    text: S.of(context).password,
                    style: CustomTextStyle.k500MediumF12,
                  ),
                ],
              ),
              hGap5,
              CustomFormField(
                stream: const Stream.empty(),
                keyboardType: TextInputType.text,
                hint: S.of(context).password,
                onChanged: (v){},
              ),

              hGap15,

              /// Confirm Password
              Row(
                children: [
                  StyledText(
                    text: S.of(context).confirm_password,
                    style: CustomTextStyle.k500MediumF12,
                  ),
                ],
              ),
              hGap5,
              CustomFormField(
                stream: const Stream.empty(),
                keyboardType: TextInputType.text,
                hint: S.of(context).confirm_password,
                onChanged: (v){},
              ),

              const Spacer(),

              CustomBtn(
                label: S.of(context).register,
                textStyle:  CustomTextStyle.k500MediumF20.copyWith(
                  color: AppColors.onPrimary,),
                onPressed: () {

                },
              ),
              hGap40,

            ],
          ),
        ),
      ),
    );
  }
}
