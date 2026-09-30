import 'package:snapcalls_app/core/core.dart';
import 'package:flutter/material.dart';

class CustomTextStyle {
  CustomTextStyle._();

  static final regular = TextStyle(
    fontWeight: Dimensions.w400Regular, // FontWeight.w400
    fontFamily: UiConstants.mainFontFamily, // FontFamily.cairo
    color: AppColors.onPrimaryDark,
  );

  static final regularUnderLine = TextStyle(
    fontSize: Dimensions.f14,
    fontWeight: Dimensions.w400Regular,
    fontFamily: UiConstants.mainFontFamily,
    color: AppColors.onPrimaryDark,
    decoration: TextDecoration.underline,
  );

  static TextStyle kTextStyleF4 = TextStyle(
    fontSize: Dimensions.f4,
  ).merge(regular);

  static TextStyle kTextStyleF5 = TextStyle(
    fontSize: Dimensions.f5,
  ).merge(regular);

  static TextStyle kTextStyleF6 = TextStyle(
    fontSize: Dimensions.f6,
  ).merge(regular);

  static TextStyle kTextStyleF7 = TextStyle(
    fontSize: Dimensions.f7,
  ).merge(regular);

  static TextStyle kTextStyleF8 = TextStyle(
    fontSize: Dimensions.f8,
  ).merge(regular);

  static TextStyle kTextStyleF9 = TextStyle(
    fontSize: Dimensions.f9,
  ).merge(regular);

  static TextStyle kTextStyleF10 = TextStyle(
    fontSize: Dimensions.f10,
  ).merge(regular);

  static TextStyle kTextStyleF11 = TextStyle(
    fontSize: Dimensions.f11,
  ).merge(regular);

  static TextStyle kTextStyleF12 = TextStyle(
    fontSize: Dimensions.f12,
  ).merge(regular);

  static TextStyle kTextStyleF13 = TextStyle(
    fontSize: Dimensions.f13,
  ).merge(regular);

  static TextStyle kTextStyleF14 = TextStyle(
    fontSize: Dimensions.f14,
  ).merge(regular);

  static TextStyle kTextStyleF15 = TextStyle(
    fontSize: Dimensions.f15,
  ).merge(regular);

  static TextStyle kTextStyleF16 = TextStyle(
    fontSize: Dimensions.f16,
  ).merge(regular);

  static TextStyle kTextStyleF17 = TextStyle(
    fontSize: Dimensions.f17,
  ).merge(regular);

  static TextStyle kTextStyleF18 = TextStyle(
    fontSize: Dimensions.f18,
  ).merge(regular);

  static TextStyle kTextStyleF20 = TextStyle(
    fontSize: Dimensions.f20,
  ).merge(regular);

  static TextStyle kTextStyleF22 = TextStyle(
    fontSize: Dimensions.f22,
  ).merge(regular);

  static TextStyle kTextStyleF24 = TextStyle(
    fontSize: Dimensions.f24,
  ).merge(regular);

  static TextStyle kTextStyleF25 = TextStyle(
    fontSize: Dimensions.f25,
  ).merge(regular);

  static TextStyle kTextStyleF26 = TextStyle(
    fontSize: Dimensions.f26,
  ).merge(regular);

  static TextStyle kTextStyleF28 = TextStyle(
    fontSize: Dimensions.f28,
  ).merge(regular);

  static TextStyle kTextStyleF30 = TextStyle(
    fontSize: Dimensions.f30,
  ).merge(regular);

  static TextStyle kTextStyleF32 = TextStyle(
    fontSize: Dimensions.f32,
  ).merge(regular);

  static TextStyle kTextStyleF34 = TextStyle(
    fontSize: Dimensions.f34,
  ).merge(regular);

  static TextStyle kTextStyleF36 = TextStyle(
    fontSize: Dimensions.f36,
  ).merge(regular);

  static TextStyle kFormFieldTextStyle = TextStyle(
    fontSize: Dimensions.f14,
    fontWeight: Dimensions.w400Regular,
    fontFamily: UiConstants.mainFontFamily,
    color: AppColors.textMuted,
  );

  static TextStyle kGreyTextStyle = TextStyle(
    fontSize: Dimensions.f14,
    fontWeight: Dimensions.w400Regular,
    fontFamily: UiConstants.mainFontFamily,
    color: AppColors.greyColor,
  );

  static TextStyle kBlack700BoldTextStyle = TextStyle(
    fontSize: Dimensions.f24,
    fontWeight: Dimensions.w700Bold,
    fontFamily: UiConstants.mainFontFamily,
    color: AppColors.textPrimary,
  );

  static TextStyle onBoardingTitleTextStyle = TextStyle(
    fontSize: Dimensions.f18,
    fontWeight: Dimensions.w700Bold,
    fontFamily: UiConstants.alexandriaFontFamily,
    color: AppColors.textPrimary,
  );
  static TextStyle kFormlogin = TextStyle(
    fontSize: Dimensions.f24,
    fontWeight: Dimensions.w700Bold,
    fontFamily: UiConstants.mainFontFamily,
    color: AppColors.primaryWhite,
  );

  static TextStyle kBtnTextStyle = TextStyle(
    fontSize: Dimensions.f16,
    fontWeight: Dimensions.w700Bold,
    fontFamily: UiConstants.mainFontFamily,
    color: AppColors.textPrimary,
  );
  static TextStyle kBtnWhiteTextStyle = TextStyle(
    fontSize: Dimensions.f17,
    fontWeight: Dimensions.w500Medium,
    fontFamily: UiConstants.mainFontFamily,
    color: AppColors.primaryColor,
  );
  static TextStyle k400RegularF14 = TextStyle(
    fontSize: Dimensions.f14,
    fontWeight: Dimensions.w400Regular,
    fontFamily: UiConstants.mainFontFamily,
    color: AppColors.textPrimary,
  );
  static TextStyle k400RegularF12 = TextStyle(
    fontSize: Dimensions.f12,
    fontWeight: Dimensions.w400Regular,
    fontFamily: UiConstants.mainFontFamily,
    color: AppColors.greyColor,
  );
  static TextStyle k500MediumF12 = TextStyle(
    fontSize: Dimensions.f12,
    fontWeight: Dimensions.w500Medium,
    fontFamily: UiConstants.mainFontFamily,
    color: AppColors.greyColor,
  );
  static TextStyle k500MediumF20 = TextStyle(
    fontSize: Dimensions.f20,
    fontWeight: Dimensions.w500Medium,
    fontFamily: UiConstants.mainFontFamily,
    color: AppColors.greyColor,
  );
}
