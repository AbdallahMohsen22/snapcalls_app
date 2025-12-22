import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomFormField extends StatefulWidget {

  const CustomFormField({
    super.key,
    this.stream,
    this.onChanged,
    this.isPassword = false,
    this.obscureText,
    this.keyboardType,
    this.nextAction,
    this.maxLength,
    this.maxLines = 1,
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
    this.fillColor,
    this.borderColor,
    this.validator,
  });
  final Stream? stream;
  final Function(String)? onChanged;
  final bool isPassword;
  final bool? obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? nextAction;
  final int? maxLength;
  final int? maxLines;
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
  final Color? fillColor;
  final Color? borderColor;
  final Function(String?)? validator;

  @override
  State<CustomFormField> createState() => _CustomFormFieldState();
}

class _CustomFormFieldState extends State<CustomFormField> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: widget.stream,
      builder: (ctx, snapShot) {
        return TextFormField(
          controller: widget.controller,
          onChanged: widget.onChanged,
          obscureText: widget.obscureText ?? widget.isPassword,
          obscuringCharacter: "*",
          keyboardType: widget.keyboardType,
          textInputAction: widget.nextAction,
          maxLength: widget.maxLength,
          maxLines: widget.maxLines,
          initialValue: widget.initValue,
          inputFormatters: widget.formatters,
          style: CustomTextStyle.kFormFieldTextStyle,
          decoration: InputDecoration(
            alignLabelWithHint: true,
            contentPadding: widget.contentPadding ?? EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            prefixIcon: widget.preIcon,
            suffixIcon: widget.suffixIcon ?? widget.postIcon,
            counter: const Offstage(),
            labelText: widget.label,
            floatingLabelBehavior: widget.floatingLabel
                ? FloatingLabelBehavior.always
                : FloatingLabelBehavior.auto,
            helperText: widget.helperText,
            hintText: widget.hintText ?? widget.hint,
            hintStyle: CustomTextStyle.k500MediumF12.copyWith(
              color: AppColors.hintColor
            ),
            errorText: snapShot.hasError ? snapShot.error.toString() : null,
            filled: widget.fillColor != null,
            fillColor: widget.fillColor,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: widget.borderColor ?? Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: widget.borderColor ?? Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: AppColors.primaryColor),
            ),
          ),
          validator: (value) {
            if (widget.validator != null) {
              return widget.validator!(value);
            }
            return null;
          },
        );
      },
    );
  }
}
