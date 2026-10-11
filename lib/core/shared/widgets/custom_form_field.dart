import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomFormField extends StatefulWidget {
  const CustomFormField({
    super.key,
    this.stream,
    this.onChanged,
    this.onFieldSubmitted,
    this.onTap,
    this.isPassword = false,
    this.obscureText,
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.none,
    this.nextAction,
    this.maxLength,
    this.maxLines = 1,
    this.minLines,
    this.initValue,
    this.preIcon,
    this.postIcon, // Keep for backward compatibility
    this.suffixIcon, // New alias
    this.label,
    this.hint,
    this.hintText, // New alias
    this.helperText,
    this.floatingLabel = false,
    this.formatters,
    this.contentPadding,
    this.controller,
    this.focusNode,
    this.fillColor,
    this.borderColor,
    this.textStyle,
    this.labelStyle,
    this.hintStyle,
    this.autovalidateMode,
    this.errorMaxLines,
    this.validator,
  });
  final Stream? stream;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final VoidCallback? onTap;
  final bool isPassword;
  final bool? obscureText;
  final bool enabled;
  final bool readOnly;
  final bool autofocus;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;
  final TextInputAction? nextAction;
  final int? maxLength;
  final int? maxLines;
  final int? minLines;
  final String? initValue;
  final Widget? preIcon;
  final Widget? postIcon;
  final Widget? suffixIcon;
  final String? label;
  final String? hint;
  final String? hintText;
  final String? helperText;
  final bool floatingLabel;
  final List<TextInputFormatter>? formatters;
  final EdgeInsetsGeometry? contentPadding;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final Color? fillColor;
  final Color? borderColor;
  final TextStyle? textStyle;
  final TextStyle? labelStyle;
  final TextStyle? hintStyle;
  final AutovalidateMode? autovalidateMode;
  final int? errorMaxLines;
  final FormFieldValidator<String>? validator;

  @override
  State<CustomFormField> createState() => _CustomFormFieldState();
}

class _CustomFormFieldState extends State<CustomFormField> {
  OutlineInputBorder _outlineBorder(Color color, {double width = 1}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(Dimensions.r14),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  @override
  Widget build(BuildContext context) {
    final enabledBorderColor = widget.borderColor ?? AppColors.cardBorder;
    final labelStyle = widget.labelStyle ?? CustomTextStyle.kFormFieldTextStyle;

    return StreamBuilder(
      stream: widget.stream,
      builder: (ctx, snapShot) {
        return TextFormField(
          controller: widget.controller,
          focusNode: widget.focusNode,
          onChanged: widget.onChanged,
          onFieldSubmitted: widget.onFieldSubmitted,
          onTap: widget.onTap,
          enabled: widget.enabled,
          readOnly: widget.readOnly,
          autofocus: widget.autofocus,
          obscureText: widget.obscureText ?? widget.isPassword,
          obscuringCharacter: "*",
          keyboardType: widget.keyboardType,
          textCapitalization: widget.textCapitalization,
          textInputAction: widget.nextAction,
          maxLength: widget.maxLength,
          maxLines: widget.isPassword ? 1 : widget.maxLines,
          minLines: widget.minLines,
          initialValue: widget.initValue,
          inputFormatters: widget.formatters,
          cursorColor: AppColors.accentCyan,
          style: widget.textStyle ?? CustomTextStyle.k400RegularF14,
          decoration: InputDecoration(
            alignLabelWithHint: true,
            contentPadding:
                widget.contentPadding ??
                EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            prefixIcon: widget.preIcon,
            suffixIcon: widget.suffixIcon ?? widget.postIcon,
            counter: const Offstage(),
            labelText: widget.label,
            labelStyle: labelStyle,
            floatingLabelStyle: labelStyle.copyWith(
              color: AppColors.accentCyan,
            ),
            floatingLabelBehavior: widget.floatingLabel
                ? FloatingLabelBehavior.always
                : FloatingLabelBehavior.auto,
            helperText: widget.helperText,
            helperStyle: CustomTextStyle.kTextStyleF12.copyWith(
              color: AppColors.textMuted,
            ),
            hintText: widget.hintText ?? widget.hint,
            hintStyle: widget.hintStyle ?? CustomTextStyle.kFormFieldTextStyle,
            errorText: snapShot.hasError ? snapShot.error.toString() : null,
            errorMaxLines: widget.errorMaxLines,
            errorStyle: CustomTextStyle.kTextStyleF12.copyWith(
              color: AppColors.errorColor,
            ),
            filled: true,
            fillColor: !widget.enabled
                ? AppColors.surface
                : widget.fillColor ?? AppColors.card,
            border: _outlineBorder(enabledBorderColor),
            enabledBorder: _outlineBorder(enabledBorderColor),
            disabledBorder: _outlineBorder(AppColors.cardBorder),
            focusedBorder: _outlineBorder(AppColors.accentCyan, width: 1.4),
            errorBorder: _outlineBorder(AppColors.errorColor),
            focusedErrorBorder: _outlineBorder(
              AppColors.errorColor,
              width: 1.5,
            ),
          ),
          autovalidateMode: widget.autovalidateMode,
          validator: widget.validator,
        );
      },
    );
  }
}
