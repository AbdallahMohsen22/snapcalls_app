import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_btn.dart';
import 'package:snapcalls_app/features/auth/login/presentation/widgets/already_have_account.dart';
import 'package:snapcalls_app/gen/assets.gen.dart';
import 'package:snapcalls_app/generated/l10n.dart';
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
