import 'dart:io';

import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_btn.dart';
import 'package:snapcalls_app/cubits/auth/register_cubit/register_cubit.dart';
import 'package:snapcalls_app/cubits/auth/register_cubit/register_state.dart';
import 'package:snapcalls_app/generated/l10n.dart';
import 'package:styled_text/tags/styled_text_tag.dart';
import 'package:styled_text/widgets/styled_text.dart';
import 'package:toastification/toastification.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  /// Users must accept the Terms of Use (which forbid objectionable content)
  /// before creating an account - App Store Guideline 1.2.
  bool _acceptedTerms = false;
  File? _imageFile;
  String _selectedCountryCode = '+966';

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 70,
    );
    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
      });
    }
  }

  String _normalizePhone(String raw) {
    final trimmed = raw.trim();
    if (trimmed.startsWith('+')) return trimmed;
    if (trimmed.startsWith('00')) return '+${trimmed.substring(2)}';
    return '$_selectedCountryCode$trimmed';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<RegisterCubit>(),
      child: BlocListener<RegisterCubit, RegisterState>(
        listener: (context, state) {
          state.when(
            initial: () {},
            loading: () {},
            success: (user, token, message) {
              if (token != null && token.isNotEmpty) {
                // If token is provided, navigate to main screen
                context.pushNamedAndRemoveUntil(
                  bottomNavBarPageRoute,
                  predicate: (route) => false,
                );
              } else {
                // Otherwise, show success message and navigate to OTP or login
                context.defaultSnackBar(
                  type: ToastificationType.success,
                  title: S.of(context).ErrorHandler_success,
                  description: message ?? 'Registration successful',
                );
                // Navigate to OTP verification or login
                Future.delayed(const Duration(seconds: 1), () {
                  if (mounted && context.mounted) {
                    context.pushNamed(otpPageRoute);
                  }
                });
              }
            },
            error: (message, errors) {
              final errorMessage = errors != null && errors.isNotEmpty
                  ? errors.values.expand((e) => e).join('\n')
                  : message;
              context.defaultSnackBar(
                title: S.of(context).error,
                description: errorMessage,
                type: ToastificationType.error,
              );
            },
          );
        },
        child: Scaffold(
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    hGap60,
                    StyledText(
                      textAlign: TextAlign.center,
                      text: S.of(context).createNewAccount,
                      style: CustomTextStyle.kBlack700BoldTextStyle,
                      tags: {
                        "a": StyledTextTag(
                          style: CustomTextStyle.kTextStyleF25.copyWith(
                            color: context.customColors.onSecondary,
                          ),
                        ),
                      },
                    ),
                    hGap40,
                    GestureDetector(
                      onTap: _pickImage,
                      child: Stack(
                        children: [
                          CircleAvatar(
                            radius: 50.r,
                            backgroundColor: context.customColors.onSecondary
                                .withValues(alpha: 0.1),
                            backgroundImage: _imageFile != null
                                ? FileImage(_imageFile!)
                                : null,
                            child: _imageFile == null
                                ? Icon(
                                    Icons.person_outline,
                                    size: 50.r,
                                    color: context.customColors.onSecondary,
                                  )
                                : null,
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              padding: EdgeInsets.all(4.w),
                              decoration: BoxDecoration(
                                color: context.customColors.onSecondary,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.add_a_photo,
                                size: 20.r,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    hGap40,

                    /// Name
                    Row(
                      children: [
                        StyledText(
                          text: S.of(context).name,
                          style: CustomTextStyle.k500MediumF12,
                        ),
                      ],
                    ),
                    hGap5,
                    CustomFormField(
                      controller: _nameController,
                      stream: const Stream.empty(),
                      keyboardType: TextInputType.name,
                      hint: S.of(context).full_name,
                      onChanged: (v) {},
                    ),

                    hGap15,

                    /// Email
                    Row(
                      children: [
                        StyledText(
                          text: S.of(context).email,
                          style: CustomTextStyle.k500MediumF12,
                        ),
                      ],
                    ),
                    hGap5,
                    CustomFormField(
                      controller: _emailController,
                      stream: const Stream.empty(),
                      keyboardType: TextInputType.emailAddress,
                      hint: S.of(context).email,
                      onChanged: (v) {},
                    ),

                    hGap15,

                    /// country code + Phone section
                    Row(
                      children: [
                        StyledText(
                          text: S.of(context).phone,
                          style: CustomTextStyle.k500MediumF12,
                        ),
                      ],
                    ),
                    hGap5,
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.cardElevated,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(color: AppColors.cardBorder),
                      ),
                      child: Row(
                        children: [
                          CountryCodePicker(
                            onChanged: (code) {
                              setState(() {
                                _selectedCountryCode = code.dialCode ?? '+966';
                              });
                            },
                            initialSelection: 'SA',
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
                              hintText: S.of(context).phoneNumber,
                              hintStyle: const TextStyle(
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
                          Container(
                            width: 1,
                            height: 30.h,
                            color: AppColors.cardBorder,
                          ),
                          Expanded(
                            child: TextField(
                              controller: _phoneController,
                              keyboardType: TextInputType.phone,
                              style: TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 14.sp,
                              ),
                              decoration: InputDecoration(
                                hintText: S.of(context).phoneNumber,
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

                    hGap15,

                    /// Password
                    Row(
                      children: [
                        StyledText(
                          text: S.of(context).password,
                          style: CustomTextStyle.k500MediumF12,
                        ),
                      ],
                    ),
                    hGap5,
                    CustomFormField(
                      controller: _passwordController,
                      stream: const Stream.empty(),
                      keyboardType: TextInputType.text,
                      isPassword: true,
                      obscureText: !_isPasswordVisible,
                      hint: S.of(context).password,
                      onChanged: (v) {},
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isPasswordVisible
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          color: AppColors.hintColor,
                        ),
                        onPressed: () {
                          setState(() {
                            _isPasswordVisible = !_isPasswordVisible;
                          });
                        },
                      ),
                    ),

                    hGap15,

                    /// Confirm Password
                    Row(
                      children: [
                        StyledText(
                          text: S.of(context).confirm_password,
                          style: CustomTextStyle.k500MediumF12,
                        ),
                      ],
                    ),
                    hGap5,
                    CustomFormField(
                      controller: _confirmPasswordController,
                      stream: const Stream.empty(),
                      keyboardType: TextInputType.text,
                      isPassword: true,
                      obscureText: !_isConfirmPasswordVisible,
                      hint: S.of(context).confirm_password,
                      onChanged: (v) {},
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isConfirmPasswordVisible
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          color: AppColors.hintColor,
                        ),
                        onPressed: () {
                          setState(() {
                            _isConfirmPasswordVisible =
                                !_isConfirmPasswordVisible;
                          });
                        },
                      ),
                    ),

                    hGap15,
                    _TermsConsent(
                      accepted: _acceptedTerms,
                      onChanged: (value) =>
                          setState(() => _acceptedTerms = value),
                    ),

                    //const Spacer(),
                    hGap40,
                    BlocBuilder<RegisterCubit, RegisterState>(
                      builder: (context, state) {
                        final isLoading = state.maybeWhen(
                          loading: () => true,
                          orElse: () => false,
                        );

                        return CustomBtn(
                          label: S.of(context).register,
                          textStyle: CustomTextStyle.k500MediumF20.copyWith(
                            color: AppColors.onPrimary,
                          ),
                          isLoading: isLoading,
                          onPressed: () {
                            if (_nameController.text.isEmpty ||
                                _emailController.text.isEmpty ||
                                _phoneController.text.isEmpty ||
                                _passwordController.text.isEmpty ||
                                _confirmPasswordController.text.isEmpty) {
                              context.defaultSnackBar(
                                title: S.of(context).error,
                                description: S.of(context).pleaseFillAllFields,
                                type: ToastificationType.error,
                              );
                              return;
                            }

                            if (!_acceptedTerms) {
                              context.defaultSnackBar(
                                title: S.of(context).error,
                                description: S.of(context).termsMustAccept,
                                type: ToastificationType.error,
                              );
                              return;
                            }

                            if (_passwordController.text !=
                                _confirmPasswordController.text) {
                              context.defaultSnackBar(
                                title: S.of(context).error,
                                description: S.of(context).passwordsDoNotMatch,
                                type: ToastificationType.error,
                              );
                              return;
                            }

                            context.read<RegisterCubit>().register(
                              name: _nameController.text.trim(),
                              email: _emailController.text.trim(),
                              phone: _normalizePhone(_phoneController.text),
                              password: _passwordController.text,
                              passwordConfirmation:
                                  _confirmPasswordController.text,
                              avatar: _imageFile?.path,
                            );
                          },
                        );
                      },
                    ),
                    hGap40,
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// "I agree to the Terms of Use and Privacy Policy" checkbox, with links to
/// both documents and the zero-tolerance note for objectionable content.
class _TermsConsent extends StatelessWidget {
  const _TermsConsent({required this.accepted, required this.onChanged});

  final bool accepted;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final tr = S.of(context);
    final linkStyle = TextStyle(
      color: AppColors.accentCyan,
      fontSize: 13.sp,
      fontWeight: FontWeight.w600,
      decoration: TextDecoration.underline,
      decorationColor: AppColors.accentCyan,
    );
    final textStyle = TextStyle(
      color: AppColors.textSecondary,
      fontSize: 13.sp,
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Checkbox(
          value: accepted,
          onChanged: (value) => onChanged(value ?? false),
        ),
        SizedBox(width: 6.w),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(top: 2.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 4.w,
                  runSpacing: 2.h,
                  children: [
                    GestureDetector(
                      onTap: () => onChanged(!accepted),
                      child: Text(tr.termsAgreePrefix, style: textStyle),
                    ),
                    GestureDetector(
                      onTap: () => context.pushNamed(termsConditionsPageRoute),
                      child: Text(tr.termsOfUseLink, style: linkStyle),
                    ),
                    Text(tr.termsAnd, style: textStyle),
                    GestureDetector(
                      onTap: () => context.pushNamed(privacyPolicyPageRoute),
                      child: Text(tr.privacyPolicyLink, style: linkStyle),
                    ),
                  ],
                ),
                SizedBox(height: 4.h),
                Text(
                  tr.termsZeroTolerance,
                  style: TextStyle(color: AppColors.textMuted, fontSize: 12.sp),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
