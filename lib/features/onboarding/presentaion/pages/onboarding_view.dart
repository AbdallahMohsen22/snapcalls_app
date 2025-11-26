import 'dart:ui';

import 'package:snapcalls_app/core/constants/cache_constants.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/helpers/cache_helper.dart';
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

          ///SmoothPageIndicator
          Positioned(
            bottom: 200,
            child: SmoothPageIndicator(
              controller: _indicatorController, // PageController
              count: _onBoardingData.length,
              effect: ScrollingDotsEffect(
                dotWidth: 13.w, // set dot size
                dotHeight: 13.h, // set dot size
                activeDotScale: 1, // prevents active dot from growing
                activeDotColor: AppColors.primaryColor,
              ),
            ),
          ),

          /// Continue & Back buttons
          Positioned(
            bottom: 15,
            left: 10,
            right: 0,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  continueButton(
                    context,
                    () {
                      if (currentIndex < _onBoardingData.length - 1) {
                        setState(() {
                          currentIndex += 1;
                          _indicatorController.animateToPage(
                            currentIndex,
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.linear,
                          );
                        });
                      } else {
                        CacheHelper.setData(
                          CacheConstants.haveSeenOnBoarding,
                          true,
                        );
                        context.pushNamed(authPageRoute);
                      }
                    },
                    () {
                      CacheHelper.setData(
                        CacheConstants.haveSeenOnBoarding,
                        true,
                      );
                      context.pushNamed(authPageRoute);
                    },
                  ),

                  backButton(
                    context,
                    () {
                      if (currentIndex > 0) {
                        setState(() {
                          currentIndex -= 1;
                          _indicatorController.animateToPage(
                            currentIndex,
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.linear,
                          );
                        });
                      } else {
                        //context.pushNamed(authPageRoute);
                      }
                    },
                    () {
                      //context.pushNamed(authPageRoute);
                    },
                  ),
                ],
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
