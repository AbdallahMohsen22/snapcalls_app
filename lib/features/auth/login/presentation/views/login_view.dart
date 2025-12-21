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
                type: ToastificationType.error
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
                  CustomFormField(
                    controller: _phoneController,
                    stream: const Stream.empty(),
                    keyboardType: TextInputType.phone,
                    hint: S.of(context).phone,
                    onChanged: (v) {},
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
                          if (_phoneController.text.isEmpty ||
                              _passwordController.text.isEmpty) {
                            context.defaultSnackBar(
                              title: S.of(context).error,
                              type: ToastificationType.error,
                              description: S.of(context).pleaseFillAllFields,
                            );
                            return;
                          }
                          context.read<LoginCubit>().login(
                                _phoneController.text.trim(),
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
