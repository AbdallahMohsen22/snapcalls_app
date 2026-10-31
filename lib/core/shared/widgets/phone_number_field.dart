import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/utils/phone_validator.dart';
import 'package:snapcalls_app/generated/l10n.dart';

/// Country code picker + phone input used by login and register.
///
/// Saudi Arabia (+966), Sweden (+46) and Egypt (+20) are pinned at the top of
/// the picker. The field accepts digits only (Arabic digits are converted),
/// limits the length per country and shows [errorText] under the box.
class PhoneNumberField extends StatelessWidget {
  const PhoneNumberField({
    required this.controller,
    required this.dialCode,
    required this.onDialCodeChanged,
    this.errorText,
    this.onChanged,
    this.textInputAction = TextInputAction.next,
    super.key,
  });

  final TextEditingController controller;
  final String dialCode;
  final ValueChanged<String> onDialCodeChanged;
  final String? errorText;
  final ValueChanged<String>? onChanged;
  final TextInputAction textInputAction;

  /// Builds the localized error message for a failed [PhoneValidator] result.
  static String errorMessage(
    BuildContext context,
    PhoneValidationError error,
    String dialCode,
  ) {
    final tr = S.of(context);
    if (error == PhoneValidationError.empty) return tr.phoneRequired;
    final example = PhoneValidator.ruleFor(dialCode).example;
    return example.isEmpty ? tr.phoneInvalid : tr.phoneInvalidExample(example);
  }

  @override
  Widget build(BuildContext context) {
    final rule = PhoneValidator.ruleFor(dialCode);
    final hasError = errorText != null;

    // Phone numbers always read left-to-right, also in Arabic.
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            decoration: BoxDecoration(
              color: AppColors.cardElevated,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: hasError ? AppColors.errorColor : AppColors.cardBorder,
              ),
            ),
            child: Row(
              children: [
                CountryCodePicker(
                  onChanged: (code) =>
                      onDialCodeChanged(code.dialCode ?? dialCode),
                  initialSelection: dialCode,
                  favorite: PhoneValidator.favoriteDialCodes,
                  showFlagDialog: true,
                  headerText: S.of(context).selectCountry,
                  headerTextStyle: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                  ),
                  closeIcon: const Icon(
                    Icons.close_rounded,
                    color: AppColors.textSecondary,
                  ),
                  textStyle: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  dialogBackgroundColor: AppColors.surface,
                  barrierColor: Colors.black54,
                  dialogTextStyle: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14.sp,
                  ),
                  searchStyle: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14.sp,
                  ),
                  searchDecoration: InputDecoration(
                    hintText: S.of(context).searchCountry,
                    hintStyle: const TextStyle(color: AppColors.textMuted),
                    prefixIcon: const Icon(
                      Icons.search_rounded,
                      color: AppColors.textMuted,
                    ),
                    filled: true,
                    fillColor: AppColors.cardElevated,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.r),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 6.w),
                ),
                Container(width: 1, height: 30.h, color: AppColors.cardBorder),
                Expanded(
                  child: TextField(
                    controller: controller,
                    keyboardType: TextInputType.phone,
                    textInputAction: textInputAction,
                    autofillHints: const [AutofillHints.telephoneNumberNational],
                    inputFormatters: [
                      _DigitsFormatter(),
                      LengthLimitingTextInputFormatter(rule.maxInputLength),
                    ],
                    onChanged: onChanged,
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 14.sp,
                      letterSpacing: 0.5,
                    ),
                    decoration: InputDecoration(
                      hintText: rule.hint.isEmpty
                          ? S.of(context).phoneNumber
                          : rule.hint,
                      hintStyle: TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 14.sp,
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 14.h,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            alignment: Alignment.topCenter,
            child: hasError
                ? Directionality(
                    textDirection: Directionality.of(context),
                    child: Padding(
                      padding: EdgeInsetsDirectional.only(
                        top: 6.h,
                        start: 4.w,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.error_outline_rounded,
                            size: 14.sp,
                            color: AppColors.errorColor,
                          ),
                          SizedBox(width: 4.w),
                          Expanded(
                            child: Text(
                              errorText!,
                              style: TextStyle(
                                color: AppColors.errorColor,
                                fontSize: 12.sp,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}

/// Keeps digits only and converts Arabic-Indic / Persian digits to ASCII.
class _DigitsFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = PhoneValidator.digitsOnly(newValue.text);
    if (digits == newValue.text) return newValue;
    return TextEditingValue(
      text: digits,
      selection: TextSelection.collapsed(offset: digits.length),
    );
  }
}
