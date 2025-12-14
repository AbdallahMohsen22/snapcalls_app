import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_btn.dart';
import 'package:snapcalls_app/generated/l10n.dart';
import 'package:styled_text/tags/styled_text_tag.dart';
import 'package:styled_text/widgets/styled_text.dart';

class OtpVerification extends StatelessWidget {
  final String? phone;
  const OtpVerification({super.key, this.phone});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              hGap60,

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    S.of(context).enterOtpCode,
                    style: CustomTextStyle.kTextStyleF24.copyWith(
                      color: context.customColors.black,
                      fontWeight: Dimensions.w700Bold
                    ),
                  ),
                ],
              ),

              hGap10,
              StyledText(
                text: S
                    .of(context)
                    .enterThe4NumbersThatWereSentToYourPhone(
                  phone ?? '55****',
                ),
                style: CustomTextStyle.kTextStyleF12.copyWith(
                  color: context.customColors.onPrimarySubtitle,
                ),
                tags: {
                  "a": StyledTextTag(
                    style: CustomTextStyle.kTextStyleF12.copyWith(
                      fontWeight: Dimensions.w700Bold,
                      color: context.customColors.black,
                    ),
                  ),
                },
              ),

              hGap30,
              Padding(
                padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: Dimensions.p57,
                ),
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: Pinput(
                    length: 6,
                    keyboardType: TextInputType.number,
                    onChanged: (code) {
                      // if (code.length == 6) {
                      //   formKey.currentState!.validate();
                      // }
                    },
                    //controller: pinCtrl,
                    validator: (value) {
                      return value == null || value.length < 6
                          ? S.of(context).pinIsIncorrect
                          : null;
                    },
                    mainAxisAlignment:
                    MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    defaultPinTheme: PinTheme(
                      height: 60,
                      textStyle: CustomTextStyle.kBtnTextStyle,
                      decoration: BoxDecoration(
                        color: AppColors.primaryWhite.shade100,
                        borderRadius: BorderRadius.all(
                          Radius.circular(Dimensions.r10),
                        ),
                        border: Border.all(
                          color: AppColors.primaryWhite.shade100,
                          width: 1.6,
                        ),
                      ),
                    ),
                    focusedPinTheme: PinTheme(
                      height: 60,
                      textStyle: CustomTextStyle.kBtnTextStyle,
                      decoration: BoxDecoration(
                        color: AppColors.primaryWhite.shade100,
                        borderRadius: BorderRadius.all(
                          Radius.circular(Dimensions.r10),
                        ),
                        border: Border.all(
                          color: AppColors.primaryColor,
                          width: 1.6,
                        ),
                      ),
                    ),
                  ),
                ),


              ),
              hGap25,

              Text(
                S.of(context).resendOtp,
                style: CustomTextStyle.kTextStyleF14.copyWith(
                    color: context.customColors.black,
                    fontWeight: Dimensions.w400Regular
                ),
              ),
              const Spacer(),

              CustomBtn(
                label: S.of(context).confirm,
                textStyle:  CustomTextStyle.k500MediumF20.copyWith(
                  color: AppColors.onPrimary,),
                onPressed: () => context.pushNamedAndRemoveUntil(
                  bottomNavBarPageRoute,
                  predicate: (route) => false,
                ),
              ),
              hGap40,
            ],
          ),
        ),
      ),
    );
  }
}
