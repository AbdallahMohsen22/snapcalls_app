import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_btn.dart';
import 'package:snapcalls_app/cubits/auth/login_cubit/login_cubit.dart';
import 'package:snapcalls_app/cubits/auth/login_cubit/login_state.dart';
import 'package:snapcalls_app/features/auth/login/presentation/widgets/donot_have_acc_widget.dart';
import 'package:snapcalls_app/generated/l10n.dart';
import 'package:styled_text/styled_text.dart';
import 'package:toastification/toastification.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordVisible = false;
  String _selectedCountryCode = '+966';

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String _normalizePhone(String raw) {
    final trimmed = raw.trim();
    if (trimmed.startsWith('+')) return trimmed;
    if (trimmed.startsWith('00')) return '+${trimmed.substring(2)}';
    return '$_selectedCountryCode$trimmed';
  }

  void _selectDemoAccount(String phoneDigits) {
    setState(() {
      _selectedCountryCode = '+46';
      _phoneController.text = phoneDigits;
      _passwordController.text = 'Reviewer@123456';
    });
  }

  String get _initialCountrySelection {
    if (_selectedCountryCode == '+46') return 'SE';
    if (_selectedCountryCode == '+966') return 'SA';
    return _selectedCountryCode;
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<LoginCubit>(),
      child: BlocListener<LoginCubit, LoginState>(
        listener: (context, state) {
          state.when(
            initial: () {},
            loading: () {},
            success: (user, token) {
              context.pushNamedAndRemoveUntil(
                bottomNavBarPageRoute,
                predicate: (route) => false,
              );
            },
            error: (message) {
              context.defaultSnackBar(
                title: S.of(context).error,
                description: message,
                type: ToastificationType.error,
              );
            },
          );
        },
        child: Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  hGap40,
                  StyledText(
                    textAlign: TextAlign.center,
                    text: S.of(context).login,
                    style: CustomTextStyle.kBlack700BoldTextStyle,
                    tags: {
                      "a": StyledTextTag(
                        style: CustomTextStyle.kTextStyleF25.copyWith(
                          color: context.customColors.onSecondary,
                        ),
                      ),
                    },
                  ),
                  hGap30,

                  // App Review Demo Accounts Helper Card
                  Container(
                    padding: EdgeInsets.all(12.r),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.cardElevated,
                          AppColors.card,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(14.r),
                      border: Border.all(
                        color: AppColors.accentCyan.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.verified_user_outlined,
                              size: 18.r,
                              color: AppColors.accentCyan,
                            ),
                            SizedBox(width: 8.w),
                            Expanded(
                              child: Text(
                                S.of(context).demoAccountsTitle,
                                style: TextStyle(
                                  color: AppColors.accentCyan,
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          S.of(context).demoAccountSubtitle,
                          style: TextStyle(
                            color: AppColors.textMuted,
                            fontSize: 11.sp,
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () => _selectDemoAccount('700000001'),
                                style: OutlinedButton.styleFrom(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 8.h,
                                    horizontal: 6.w,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                  side: BorderSide(
                                    color: _phoneController.text == '700000001'
                                        ? AppColors.accentCyan
                                        : AppColors.cardBorder,
                                  ),
                                  backgroundColor:
                                      _phoneController.text == '700000001'
                                          ? AppColors.accentCyan.withValues(
                                              alpha: 0.1,
                                            )
                                          : Colors.transparent,
                                ),
                                child: Text(
                                  S.of(context).demoAccountA,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 11.sp,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () => _selectDemoAccount('700000002'),
                                style: OutlinedButton.styleFrom(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 8.h,
                                    horizontal: 6.w,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                  side: BorderSide(
                                    color: _phoneController.text == '700000002'
                                        ? AppColors.accentCyan
                                        : AppColors.cardBorder,
                                  ),
                                  backgroundColor:
                                      _phoneController.text == '700000002'
                                          ? AppColors.accentCyan.withValues(
                                              alpha: 0.1,
                                            )
                                          : Colors.transparent,
                                ),
                                child: Text(
                                  S.of(context).demoAccountB,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 11.sp,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  hGap25,

                  Row(
                    children: [
                      StyledText(
                        text: S.of(context).phoneNumber,
                        style: CustomTextStyle.k500MediumF12,
                      ),
                    ],
                  ),
                  hGap5,
                  // Country code + phone row
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.cardElevated,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: AppColors.cardBorder),
                    ),
                    child: Row(
                      children: [
                        CountryCodePicker(
                          key: ValueKey(_selectedCountryCode),
                          onChanged: (code) {
                            setState(() {
                              _selectedCountryCode = code.dialCode ?? '+966';
                            });
                          },
                          initialSelection: _initialCountrySelection,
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
                              hintText: S.of(context).phone,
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

                  hGap20,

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

                  hGap40,

                  BlocBuilder<LoginCubit, LoginState>(
                    builder: (context, state) {
                      final isLoading = state.maybeWhen(
                        loading: () => true,
                        orElse: () => false,
                      );

                      return CustomBtn(
                        label: S.of(context).login,
                        textStyle: CustomTextStyle.k500MediumF20.copyWith(
                          color: AppColors.onPrimary,
                        ),
                        isLoading: isLoading,
                        onPressed: () {
                          if (_phoneController.text.trim().isEmpty ||
                              _passwordController.text.isEmpty) {
                            context.defaultSnackBar(
                              title: S.of(context).error,
                              type: ToastificationType.error,
                              description: S.of(context).pleaseFillAllFields,
                            );
                            return;
                          }
                          final phone = _normalizePhone(_phoneController.text);
                          context.read<LoginCubit>().login(
                            phone,
                            _passwordController.text,
                          );
                        },
                      );
                    },
                  ),
                  hGap20,
                  const DoNotHaveAccWidget(),
                  hGap30,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
