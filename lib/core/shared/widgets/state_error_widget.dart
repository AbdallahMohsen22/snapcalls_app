import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/exceptions/base/failure_class.dart';
import 'package:snapcalls_app/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class StateErrorWidget extends StatelessWidget {
  const StateErrorWidget({
    required this.failure,
    super.key,
  });
  final Failure failure;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Dimensions.p50),
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(Dimensions.p16),
          decoration: BoxDecoration(
            color: AppColors.errorContainerColor,
            borderRadius: BorderRadius.circular(
              Dimensions.r25,
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error,
                  color: context.customColors.errorColor,
                  size: 60,
                ),
                Gap(10.h),
                Text(
                  S.of(context).ErrorWidgets_errorOccurred,
                  style: TextStyle(
                    fontSize: Dimensions.f18,
                    fontWeight: FontWeight.bold,
                    color: context.customColors.errorColor,
                  ),
                ),
                Gap(10.h),
                Text(
                  "${S.of(context).ErrorWidgets_errorCode}:",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: Dimensions.f20,
                    fontWeight: FontWeight.bold,
                    color: context.customColors.errorColor,
                  ),
                ),
                Text(
                  failure.code.toString(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: Dimensions.f16,
                    fontWeight: FontWeight.bold,
                    color: context.customColors.errorColor,
                  ),
                ),
                Gap(10.h),
                Text(
                  failure.message,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: Dimensions.f14,
                    fontWeight: FontWeight.bold,
                    color: context.customColors.errorColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
