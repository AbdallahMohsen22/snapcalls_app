import 'dart:ui';

import 'package:snapcalls_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DataContainer extends StatelessWidget {
  const DataContainer({required this.dataWidget, super.key});
  final Widget dataWidget;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.all(Dimensions.p20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(Dimensions.r30),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            // height: context.queryHeight / 2.5,
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: Dimensions.p16.w,
              vertical: Dimensions.p25.h,
            ),
            decoration: BoxDecoration(
              color: AppColors.primaryWhite.withValues(alpha: 0.04),
              borderRadius: BorderRadius.circular(Dimensions.r30),
              gradient: LinearGradient(
                colors: [
                  AppColors.primaryWhite,
                  AppColors.primaryWhite.withValues(alpha: 0),
                  AppColors.primaryWhite.withValues(alpha: 0.7),
                ],
              ),
              backgroundBlendMode: BlendMode.overlay,
            ),
            child: dataWidget,
          ),
        ),
      ),
    );
  }
}
