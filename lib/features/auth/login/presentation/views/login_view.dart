import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_btn.dart';
import 'package:snapcalls_app/core/shared/widgets/phone_number_field.dart';
import 'package:snapcalls_app/core/utils/phone_validator.dart';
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
  String _selectedCountryCode = PhoneValidator.defaultDialCode;
  String? _phoneError;

  /// Validates the phone, shows the inline error and returns the
  /// international number (e.g. +966512345678) when it is valid.
  String? _validatePhone() {
    final result = PhoneValidator.validate(
      _selectedCountryCode,
      _phoneController.text,
    );
    setState(() {
      _phoneError = result.isValid
          ? null
          : PhoneNumberField.errorMessage(
              context,
              result.error!,
              _selectedCountryCode,
            );
    });
    return result.e164;
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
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
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                children: [
                  hGap60,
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
                  hGap60,

                  Row(
                    children: [
                      StyledText(
                        text: S.of(context).phoneNumber,
                        style: CustomTextStyle.k500MediumF12,
                      ),
                    ],
                  ),
                  hGap5,
                  PhoneNumberField(
                    controller: _phoneController,
                    dialCode: _selectedCountryCode,
                    errorText: _phoneError,
                    onDialCodeChanged: (code) {
                      setState(() => _selectedCountryCode = code);
                      if (_phoneError != null) _validatePhone();
                    },
                    onChanged: (_) {
                      if (_phoneError != null) {
                        setState(() => _phoneError = null);
                      }
                    },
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

                  const Spacer(),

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
                          FocusScope.of(context).unfocus();
                          final phone = _validatePhone();
                          if (phone == null) return;
                          if (_passwordController.text.isEmpty) {
                            context.defaultSnackBar(
                              title: S.of(context).error,
                              type: ToastificationType.error,
                              description: S.of(context).pleaseFillAllFields,
                            );
                            return;
                          }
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
                  hGap20,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
