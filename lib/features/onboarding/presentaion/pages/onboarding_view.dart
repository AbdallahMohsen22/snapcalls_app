import 'dart:ui';

import 'package:snapcalls_app/core/constants/cache_constants.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/helpers/cache_helper.dart';
import 'package:snapcalls_app/core/router/routes.dart';
import 'package:snapcalls_app/features/auth/login/ui/widgets/already_have_account.dart';
import 'package:snapcalls_app/gen/assets.gen.dart';
import 'package:snapcalls_app/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:styled_text/styled_text.dart';

part '../manager/onboarding_view_controller.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends OnboardingViewController {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          /// Asset Image cover
          PageView.builder(
            controller: _indicatorController,
            onPageChanged: (index) {
              setState(() {
                currentIndex = index;
              });
              logI("Current Index: $currentIndex");
              logI("Title: ${_onBoardingData[currentIndex]["title"]}");
            },
            itemCount: _onBoardingData.length,
            itemBuilder: (context, index) {
              return Container(
                width: context.queryWidth,
                height: context.queryHeight,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(_onBoardingData[index]["img"] ?? ""),
                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
          ),

          /// Title
          Positioned(
            bottom: 190,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(Dimensions.r30),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                child: Container(
                  // height: context.queryHeight *0.35,
                  padding: EdgeInsetsDirectional.symmetric(
                    horizontal: Dimensions.p16.w,
                    vertical: Dimensions.p25.h,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      StyledText(
                        textAlign: TextAlign.center,
                        text: _onBoardingData[currentIndex]["title"] ?? "",
                        style: CustomTextStyle.onBoardingTitleTextStyle,
                        tags: {
                          "a": StyledTextTag(
                            style: CustomTextStyle.kTextStyleF25.copyWith(
                              color: context.customColors.onSecondary,
                            ),
                          ),
                        },
                      ),
                      hGap10,
                    ],
                  ),
                ),
              ),
            ),
          ),

          /// SubTitle
          Positioned(
            bottom: 150,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(Dimensions.r30),
              child: Container(
                // height: context.queryHeight *0.35,
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: Dimensions.p16.w,
                  vertical: Dimensions.p25.h,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    StyledText(
                      textAlign: TextAlign.center,
                      text: S.of(context).betterCallManagement,
                      style: CustomTextStyle.k400RegularF14,
                      tags: {
                        "a": StyledTextTag(
                          style: CustomTextStyle.kTextStyleF25.copyWith(
                            color: context.customColors.onSecondary,
                          ),
                        ),
                      },
                    ),
                    hGap10,
                  ],
                ),
              ),
            ),
          ),

          /// Start button
          Positioned(
            bottom: 90,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: SizedBox(
                width: 260.w,
                height: 52.h,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(Dimensions.r30),
                    ),
                  ),
                  onPressed: () {
                    Navigator.of(context).pushReplacementNamed(
                      loginPageRoute,
                      arguments: {"source": "onboarding"},
                    );
                  },
                  child: Text(
                    S.of(context).start,
                    style: CustomTextStyle.k400RegularF14.copyWith(
                      color: AppColors.onPrimary,
                    ),
                  ),
                ),
              ),
            ),
          ),


          Positioned(
            bottom: 40,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: SizedBox(
                width: 260.w,
                height: 52.h,
                child: const AlreadyHaveAccount(),
              ),
            ),
          ),

        ],
      ),
    );
  }
}

Widget continueButton(
  BuildContext context,
  VoidCallback next,
  VoidCallback skip,
) {
  return GestureDetector(
    onTap: next,
    child: Center(
      child: SvgPicture.asset(AppImages.svgs.forwardButton.path),
    ),
  );
}

Widget backButton(BuildContext context, VoidCallback next, VoidCallback skip) {
  return GestureDetector(
    onTap: next,
    child: Center(
      child: SvgPicture.asset(AppImages.svgs.backButton.path),
    ),
  );
}
