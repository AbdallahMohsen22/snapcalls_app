import 'package:snapcalls_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

sealed class AppTheme {
  static ThemeData lightTheme = ThemeData(
    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: AppColors.primaryWhite,
      titleTextStyle: CustomTextStyle.kTextStyleF14.copyWith(
        color: AppColors.black,
      ),
    ),
    brightness: Brightness.light,
    fontFamily: UiConstants.mainFontFamily,
    scaffoldBackgroundColor: AppColors.primaryWhite,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryColor),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        padding: EdgeInsets.symmetric(
          horizontal: Dimensions.p12.w,
          vertical: Dimensions.p12.h,
        ),
        minimumSize: Size(double.infinity, 56.h),
        shape: RoundedRectangleBorder(
          side: const BorderSide(color: AppColors.primaryColor),
          borderRadius: BorderRadius.circular(Dimensions.r4),
        ),
        backgroundColor: AppColors.primaryWhite,
        foregroundColor: AppColors.primaryColor,
        disabledBackgroundColor: AppColors.primaryWhite,
        textStyle: CustomTextStyle.kBtnTextStyle,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      isDense: true,
      labelStyle: CustomTextStyle.kFormFieldTextStyle,
      hintStyle: CustomTextStyle.kFormFieldTextStyle,
      errorStyle: CustomTextStyle.kTextStyleF12.copyWith(
        color: AppColors.errorColor,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(Dimensions.r10),
        borderSide: BorderSide(color: AppColors.grey.shade300),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(Dimensions.r10),
        borderSide: BorderSide(color: AppColors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(Dimensions.r10),
        borderSide: const BorderSide(color: AppColors.primaryColor),
      ),
      fillColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.focused)) {
          return AppColors.primaryWhite;
        }
        return AppColors.primaryWhite;
      }),
      filled: true,
    ),
    dropdownMenuTheme: DropdownMenuThemeData(
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.primaryWhite,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Dimensions.r10),
          borderSide: BorderSide(color: AppColors.black.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Dimensions.r10),
          borderSide: BorderSide(color: AppColors.black.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Dimensions.r10),
          borderSide: const BorderSide(color: AppColors.primaryColor),
        ),
      ),
    ),
    checkboxTheme: CheckboxThemeData(
      overlayColor: WidgetStateColor.resolveWith(
        (states) => Colors.transparent,
      ),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: VisualDensity.compact,
      side: BorderSide(color: AppColors.black.shade300),
      checkColor: WidgetStateProperty.all(AppColors.primaryWhite),
    ),
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        textStyle: WidgetStatePropertyAll(
          CustomTextStyle.kTextStyleF16.copyWith(
            color: AppColors.grey.shade300,
            fontWeight: FontWeight.w400,
          ),
        ),
        elevation: const WidgetStatePropertyAll(0),
        foregroundColor: WidgetStatePropertyAll(AppColors.grey.shade300),
      ),
    ),
    datePickerTheme: DatePickerThemeData(
      inputDecorationTheme: InputDecorationTheme(
        hintStyle: CustomTextStyle.kFormFieldTextStyle,
        border: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.black.shade300),
          borderRadius: BorderRadius.circular(10.r),
        ),
      ),
      backgroundColor: AppColors.primaryWhite,
      elevation: 0,
    ),
    timePickerTheme: TimePickerThemeData(
      backgroundColor: AppColors.primaryWhite,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      hourMinuteTextStyle: CustomTextStyle.kTextStyleF24.copyWith(
        fontWeight: FontWeight.w600,
        color: AppColors.black,
      ),
      dialTextStyle: CustomTextStyle.kTextStyleF16.copyWith(
        color: AppColors.black,
      ),
      dayPeriodTextStyle: CustomTextStyle.kTextStyleF14.copyWith(
        fontWeight: FontWeight.w500,
        color: AppColors.black,
      ),
      helpTextStyle: CustomTextStyle.kTextStyleF16.copyWith(
        color: AppColors.primaryColor,
        fontWeight: FontWeight.w500,
      ),
      hourMinuteShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      dayPeriodShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.r),
        side: BorderSide(
          color: AppColors.black.shade300,
          width: 1.w,
        ),
      ),
      dialHandColor: AppColors.primaryColor,
      dialBackgroundColor: AppColors.black.shade50,
      hourMinuteColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primaryColor;
        }
        return AppColors.black.shade100;
      }),
      hourMinuteTextColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primaryWhite;
        }
        return AppColors.black;
      }),
      dayPeriodColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primaryColor;
        }
        return AppColors.primaryWhite;
      }),
      dayPeriodTextColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primaryWhite;
        }
        return AppColors.black;
      }),
      entryModeIconColor: AppColors.primaryColor,
      dayPeriodBorderSide: BorderSide(
        color: AppColors.black.shade300,
        width: 1.w,
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.primaryColor,
      foregroundColor: AppColors.primaryWhite,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      elevation: 0,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.transparent,
      selectedItemColor: AppColors.primaryColor,
      unselectedItemColor: AppColors.greyColor,
    ),
  );

  /*  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    fontFamily: FontFamily.roboto,
    scaffoldBackgroundColor: AppColors.dSurfaceColor,
    colorScheme: ColorScheme.fromSeed(
      brightness: Brightness.dark,
      seedColor: AppColors.primaryWhite.shade900,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(
          horizontal: Dimensions.p10.w,
          vertical: Dimensions.p10.h,
        ),
        minimumSize: Size(
          double.infinity,
          0.07.sh,
        ),
        shape: RoundedRectangleBorder(
          side: const BorderSide(
            color: AppColors.secondaryDarkBlue,
          ),
          borderRadius: BorderRadius.circular(
            Dimensions.r12,
          ),
        ),
        backgroundColor: AppColors.secondaryDarkBlue,
        foregroundColor: AppColors.lSurfaceContainerLowest,
        textStyle: CustomTextStyle.kBtnTextStyle,
        // alignment: Alignment.center,
      ),
    ),
      inputDecorationTheme: InputDecorationTheme(
        isDense: true,
        labelStyle: CustomTextStyle.kFormFieldTextStyle,
        hintStyle: CustomTextStyle.kFormFieldTextStyle,
        errorStyle: CustomTextStyle.kTextStyleF12.copyWith(
          color: AppColors.errorColor,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            Dimensions.r20,
          ),
          borderSide: const BorderSide(
            color: AppColors.dOutline,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Dimensions.r20,),
          borderSide: const BorderSide(
            color: AppColors.dOutline,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Dimensions.r20,),
          borderSide: const BorderSide(
            color: AppColors.dOutline,
          ),
        ),
        fillColor: WidgetStateColor.resolveWith((states) {
          if (states.contains(WidgetState.focused)) {
            return AppColors.primaryWhite.shade700;
          }
          return AppColors.dSurfaceContainerLowest;
        }),
        filled: true,
      ),
  );*/
}
