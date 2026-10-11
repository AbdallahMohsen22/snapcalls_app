import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';

sealed class AppTheme {
  static final _colorScheme =
      ColorScheme.fromSeed(
        seedColor: AppColors.primaryColor,
        brightness: Brightness.dark,
      ).copyWith(
        primary: AppColors.primaryColor,
        onPrimary: AppColors.textPrimary,
        secondary: AppColors.accentCyan,
        onSecondary: AppColors.background,
        tertiary: AppColors.accentPurple,
        surface: AppColors.card,
        onSurface: AppColors.textPrimary,
        onSurfaceVariant: AppColors.textMuted,
        surfaceContainerLowest: AppColors.background,
        surfaceContainerLow: AppColors.surface,
        surfaceContainer: AppColors.card,
        surfaceContainerHigh: AppColors.cardElevated,
        surfaceContainerHighest: AppColors.cardElevated,
        outline: AppColors.borderStrong,
        outlineVariant: AppColors.cardBorder,
        error: AppColors.errorColor,
        onError: AppColors.textPrimary,
        surfaceTint: Colors.transparent,
      );

  static OutlineInputBorder _inputBorder(Color color, {double width = 1}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(Dimensions.r14),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  static RoundedRectangleBorder _roundedShape(
    double radius, {
    BorderSide? side,
  }) {
    return RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
      side: side ?? BorderSide.none,
    );
  }

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    fontFamily: UiConstants.mainFontFamily,
    colorScheme: _colorScheme,
    scaffoldBackgroundColor: AppColors.background,
    canvasColor: AppColors.background,
    cardColor: AppColors.card,
    dividerColor: AppColors.cardBorder,
    hintColor: AppColors.textMuted,
    splashFactory: InkSparkle.splashFactory,
    appBarTheme: AppBarTheme(
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      foregroundColor: AppColors.textPrimary,
      iconTheme: const IconThemeData(color: AppColors.textPrimary),
      systemOverlayStyle: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: AppColors.surface,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      titleTextStyle: CustomTextStyle.kTextStyleF17.copyWith(
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w700,
      ),
    ),
    iconTheme: const IconThemeData(color: AppColors.textSecondary),
    dividerTheme: const DividerThemeData(
      color: AppColors.cardBorder,
      thickness: 1,
      space: 1,
    ),
    cardTheme: CardThemeData(
      color: AppColors.card,
      elevation: 0,
      margin: EdgeInsets.zero,
      surfaceTintColor: Colors.transparent,
      shape: _roundedShape(
        Dimensions.r16,
        side: const BorderSide(color: AppColors.cardBorder),
      ),
    ),
    listTileTheme: const ListTileThemeData(
      iconColor: AppColors.textSecondary,
      textColor: AppColors.textPrimary,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        padding: EdgeInsets.symmetric(
          horizontal: Dimensions.p16.w,
          vertical: Dimensions.p14.h,
        ),
        minimumSize: Size(double.infinity, 54.h),
        shape: _roundedShape(Dimensions.r30),
        backgroundColor: AppColors.primaryColor,
        foregroundColor: AppColors.textPrimary,
        disabledBackgroundColor: AppColors.cardElevated,
        disabledForegroundColor: AppColors.textMuted,
        shadowColor: AppColors.primaryColor.withValues(alpha: 0.5),
        textStyle: CustomTextStyle.kBtnTextStyle,
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: AppColors.textPrimary,
        shape: _roundedShape(Dimensions.r14),
        textStyle: CustomTextStyle.kTextStyleF14.copyWith(
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.textPrimary,
        backgroundColor: AppColors.card,
        side: const BorderSide(color: AppColors.cardBorder),
        shape: _roundedShape(Dimensions.r14),
        textStyle: CustomTextStyle.kTextStyleF14.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.accentCyan,
        textStyle: CustomTextStyle.kTextStyleF14.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(foregroundColor: AppColors.textPrimary),
    ),
    inputDecorationTheme: InputDecorationTheme(
      isDense: true,
      filled: true,
      fillColor: AppColors.card,
      labelStyle: CustomTextStyle.kFormFieldTextStyle,
      hintStyle: CustomTextStyle.kFormFieldTextStyle,
      floatingLabelStyle: CustomTextStyle.kFormFieldTextStyle.copyWith(
        color: AppColors.accentCyan,
      ),
      prefixIconColor: AppColors.textMuted,
      suffixIconColor: AppColors.textMuted,
      errorStyle: CustomTextStyle.kTextStyleF12.copyWith(
        color: AppColors.errorColor,
      ),
      border: _inputBorder(AppColors.cardBorder),
      enabledBorder: _inputBorder(AppColors.cardBorder),
      disabledBorder: _inputBorder(AppColors.cardBorder),
      focusedBorder: _inputBorder(AppColors.accentCyan, width: 1.4),
      errorBorder: _inputBorder(AppColors.errorColor),
      focusedErrorBorder: _inputBorder(AppColors.errorColor, width: 1.4),
    ),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: AppColors.accentCyan,
      selectionColor: AppColors.accentCyan.withValues(alpha: 0.3),
      selectionHandleColor: AppColors.accentCyan,
    ),
    dropdownMenuTheme: DropdownMenuThemeData(
      textStyle: CustomTextStyle.kTextStyleF14,
      menuStyle: MenuStyle(
        backgroundColor: const WidgetStatePropertyAll(AppColors.cardElevated),
        surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
        shape: WidgetStatePropertyAll(
          _roundedShape(
            Dimensions.r14,
            side: const BorderSide(color: AppColors.cardBorder),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.card,
        hintStyle: CustomTextStyle.kFormFieldTextStyle,
        border: _inputBorder(AppColors.cardBorder),
        enabledBorder: _inputBorder(AppColors.cardBorder),
        focusedBorder: _inputBorder(AppColors.accentCyan, width: 1.4),
      ),
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: AppColors.cardElevated,
      surfaceTintColor: Colors.transparent,
      textStyle: CustomTextStyle.kTextStyleF14,
      shape: _roundedShape(
        Dimensions.r14,
        side: const BorderSide(color: AppColors.cardBorder),
      ),
    ),
    checkboxTheme: CheckboxThemeData(
      overlayColor: WidgetStateColor.resolveWith(
        (states) => Colors.transparent,
      ),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: VisualDensity.compact,
      side: const BorderSide(color: AppColors.borderStrong, width: 1.5),
      fillColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? AppColors.primaryColor
            : Colors.transparent,
      ),
      checkColor: WidgetStateProperty.all(AppColors.textPrimary),
      shape: _roundedShape(Dimensions.r5),
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? AppColors.accentCyan
            : AppColors.borderStrong,
      ),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? AppColors.textPrimary
            : AppColors.textMuted,
      ),
      trackColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? AppColors.primaryColor
            : AppColors.cardElevated,
      ),
      trackOutlineColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? Colors.transparent
            : AppColors.borderStrong,
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.card,
      selectedColor: AppColors.primaryColor,
      disabledColor: AppColors.card,
      side: const BorderSide(color: AppColors.cardBorder),
      labelStyle: CustomTextStyle.kTextStyleF13,
      secondaryLabelStyle: CustomTextStyle.kTextStyleF13,
      checkmarkColor: AppColors.textPrimary,
      shape: _roundedShape(Dimensions.r20),
    ),
    tabBarTheme: TabBarThemeData(
      labelColor: AppColors.textPrimary,
      unselectedLabelColor: AppColors.textMuted,
      dividerColor: Colors.transparent,
      indicatorSize: TabBarIndicatorSize.tab,
      labelStyle: CustomTextStyle.kTextStyleF14.copyWith(
        fontWeight: FontWeight.w700,
      ),
      unselectedLabelStyle: CustomTextStyle.kTextStyleF14,
      indicator: BoxDecoration(
        gradient: AppColors.accentGradient,
        borderRadius: BorderRadius.circular(Dimensions.r12),
      ),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.accentCyan,
      linearTrackColor: AppColors.cardElevated,
      circularTrackColor: Colors.transparent,
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.card,
      surfaceTintColor: Colors.transparent,
      barrierColor: AppColors.backgroundDeep.withValues(alpha: 0.75),
      titleTextStyle: CustomTextStyle.kTextStyleF17.copyWith(
        fontWeight: FontWeight.w700,
      ),
      contentTextStyle: CustomTextStyle.kTextStyleF14.copyWith(
        color: AppColors.textSecondary,
      ),
      shape: _roundedShape(
        Dimensions.r24,
        side: const BorderSide(color: AppColors.cardBorder),
      ),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: AppColors.surface,
      modalBackgroundColor: AppColors.surface,
      surfaceTintColor: Colors.transparent,
      modalBarrierColor: AppColors.backgroundDeep.withValues(alpha: 0.75),
      dragHandleColor: AppColors.borderStrong,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        side: BorderSide(color: AppColors.cardBorder),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: const Color(0xFF1B2436),
      elevation: 8,
      contentTextStyle: CustomTextStyle.kTextStyleF14.copyWith(
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w600,
      ),
      actionTextColor: AppColors.accentCyan,
      shape: _roundedShape(
        Dimensions.r16,
        side: BorderSide(color: AppColors.accentPurple.withValues(alpha: 0.3)),
      ),
    ),
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: AppColors.cardElevated,
        borderRadius: BorderRadius.circular(Dimensions.r8),
        border: Border.all(color: AppColors.cardBorder),
      ),
      textStyle: CustomTextStyle.kTextStyleF12,
    ),
    datePickerTheme: DatePickerThemeData(
      backgroundColor: AppColors.card,
      surfaceTintColor: Colors.transparent,
      headerBackgroundColor: AppColors.surface,
      headerForegroundColor: AppColors.textPrimary,
      dividerColor: AppColors.cardBorder,
      elevation: 0,
      shape: _roundedShape(
        Dimensions.r24,
        side: const BorderSide(color: AppColors.cardBorder),
      ),
      dayForegroundColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? AppColors.textPrimary
            : states.contains(WidgetState.disabled)
            ? AppColors.borderStrong
            : AppColors.textSecondary,
      ),
      dayBackgroundColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? AppColors.primaryColor
            : Colors.transparent,
      ),
      todayForegroundColor: const WidgetStatePropertyAll(AppColors.accentCyan),
      todayBorder: const BorderSide(color: AppColors.accentCyan),
      yearForegroundColor: const WidgetStatePropertyAll(
        AppColors.textSecondary,
      ),
      cancelButtonStyle: TextButton.styleFrom(
        foregroundColor: AppColors.textMuted,
      ),
      confirmButtonStyle: TextButton.styleFrom(
        foregroundColor: AppColors.accentCyan,
      ),
      inputDecorationTheme: InputDecorationTheme(
        hintStyle: CustomTextStyle.kFormFieldTextStyle,
        border: _inputBorder(AppColors.cardBorder),
      ),
    ),
    timePickerTheme: TimePickerThemeData(
      backgroundColor: AppColors.card,
      elevation: 0,
      shape: _roundedShape(
        Dimensions.r24,
        side: const BorderSide(color: AppColors.cardBorder),
      ),
      hourMinuteTextStyle: CustomTextStyle.kTextStyleF24.copyWith(
        fontWeight: FontWeight.w600,
      ),
      dialTextStyle: CustomTextStyle.kTextStyleF16,
      dayPeriodTextStyle: CustomTextStyle.kTextStyleF14.copyWith(
        fontWeight: FontWeight.w500,
      ),
      helpTextStyle: CustomTextStyle.kTextStyleF14.copyWith(
        color: AppColors.textMuted,
        fontWeight: FontWeight.w500,
      ),
      hourMinuteShape: _roundedShape(12.r),
      dayPeriodShape: _roundedShape(
        8.r,
        side: BorderSide(color: AppColors.cardBorder, width: 1.w),
      ),
      dialHandColor: AppColors.primaryColor,
      dialBackgroundColor: AppColors.cardElevated,
      dialTextColor: WidgetStateColor.resolveWith(
        (states) => AppColors.textPrimary,
      ),
      hourMinuteColor: WidgetStateColor.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? AppColors.primaryColor
            : AppColors.cardElevated,
      ),
      hourMinuteTextColor: WidgetStateColor.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? AppColors.textPrimary
            : AppColors.textSecondary,
      ),
      dayPeriodColor: WidgetStateColor.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? AppColors.primaryColor
            : Colors.transparent,
      ),
      dayPeriodTextColor: WidgetStateColor.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? AppColors.textPrimary
            : AppColors.textMuted,
      ),
      entryModeIconColor: AppColors.accentCyan,
      dayPeriodBorderSide: BorderSide(color: AppColors.cardBorder, width: 1.w),
      cancelButtonStyle: TextButton.styleFrom(
        foregroundColor: AppColors.textMuted,
      ),
      confirmButtonStyle: TextButton.styleFrom(
        foregroundColor: AppColors.accentCyan,
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.primaryColor,
      foregroundColor: AppColors.textPrimary,
      elevation: 0,
      shape: _roundedShape(Dimensions.r18),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      elevation: 0,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.transparent,
      selectedItemColor: AppColors.accentCyan,
      unselectedItemColor: AppColors.textMuted,
    ),
  );
}
