import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:snapcalls_app/cubits/technical_support_cubit/technical_support_cubit.dart';
import 'package:snapcalls_app/cubits/technical_support_cubit/technical_support_state.dart';
import 'package:snapcalls_app/features/settings/data/models/contact_us_request_body.dart';
import 'package:snapcalls_app/features/settings/data/models/technical_support_response_model.dart';
import 'package:snapcalls_app/generated/assets.dart';

class TechnicalSupportView extends StatefulWidget {
  const TechnicalSupportView({super.key});

  @override
  State<TechnicalSupportView> createState() => _TechnicalSupportViewState();
}

class _TechnicalSupportViewState extends State<TechnicalSupportView> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _subjectController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TechnicalSupportCubit, TechnicalSupportState>(
      listener: (context, state) {
        state.maybeWhen(
          contactUsSuccess: (message) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(message),
                backgroundColor: Colors.green,
              ),
            );
            _nameController.clear();
            _emailController.clear();
            _phoneController.clear();
            _subjectController.clear();
            _messageController.clear();
          },
          contactUsError: (message) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(message),
                backgroundColor: Colors.red,
              ),
            );
          },
          orElse: () {},
        );
      },
      child: Scaffold(
        body: SafeArea(
          child: BlocBuilder<TechnicalSupportCubit, TechnicalSupportState>(
            builder: (context, state) {
              final data = state.maybeWhen(
                success: (data) => data,
                orElse: () => TechnicalSupportData(
                  supportPhone: '+966 55 768 6624',
                  supportEmail: 'mohammed@gmail.com',
                  supportAddress: 'الرياض- الملز- - 12845- طريق صلاح الدين',
                ),
              );

              return Skeletonizer(
                enabled: state.maybeMap(
                  loading: (_) => true,
                  orElse: () => false,
                ),
                child: CustomScrollView(
                  slivers: [
                    const CustomSliverAppBar(),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: Dimensions.p16.w,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: Text(
                                context.tr.technical_support,
                                style: CustomTextStyle.kTextStyleF16.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primaryColor,
                                ),
                              ),
                            ),
                            hGap35,
                            GestureDetector(
                              onTap: () {
                                if (data?.supportPhone != null &&
                                    data!.supportPhone!.isNotEmpty) {
                                  IntentUtils.makePhoneCall(data.supportPhone!);
                                }
                              },
                              child: Row(
                                children: [
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 10.w,
                                      vertical: 10.h,
                                    ),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: AppColors.primaryColor,
                                      ),
                                      borderRadius: BorderRadius.circular(5.r),
                                    ),
                                    child: SvgPicture.asset(
                                      Assets.svgsPhone2,
                                      height: 16.h,
                                      width: 16.w,
                                      colorFilter: const ColorFilter.mode(
                                        AppColors.primaryColor,
                                        BlendMode.srcIn,
                                      ),
                                    ),
                                  ),
                                  wGap15,
                                  Text(
                                    data?.supportPhone ?? '',
                                    style: CustomTextStyle.kTextStyleF14,
                                  ),
                                ],
                              ),
                            ),
                            hGap15,
                            Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 8.w,
                                    vertical: 10.h,
                                  ),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: AppColors.primaryColor,
                                    ),
                                    borderRadius: BorderRadius.circular(5.r),
                                  ),
                                  child: SvgPicture.asset(
                                    Assets.svgsMessage,
                                    height: 16.h,
                                    width: 16.w,
                                    colorFilter: const ColorFilter.mode(
                                      AppColors.primaryColor,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                ),
                                wGap15,
                                Text(
                                  data?.supportEmail ?? '',
                                  style: CustomTextStyle.kTextStyleF14,
                                ),
                              ],
                            ),
                            hGap15,
                            Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 10.w,
                                    vertical: 10.h,
                                  ),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: AppColors.primaryColor,
                                    ),
                                    borderRadius: BorderRadius.circular(5.r),
                                  ),
                                  child: SvgPicture.asset(
                                    Assets.svgsLocation,
                                    height: 16.h,
                                    width: 16.w,
                                    colorFilter: const ColorFilter.mode(
                                      AppColors.primaryColor,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                ),
                                wGap15,
                                Text(
                                  data?.supportAddress ?? '',
                                  style: CustomTextStyle.kTextStyleF14,
                                ),
                              ],
                            ),
                            hGap35,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  context.tr.leave_your_message,
                                  style: CustomTextStyle.kTextStyleF14.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primaryColor,
                                  ),
                                ),
                                wGap5,
                                SvgPicture.asset(
                                  Assets.svgsPhone,
                                  colorFilter: const ColorFilter.mode(
                                    AppColors.primaryColor,
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ],
                            ),
                            hGap35,
                            CustomFormField(
                              stream: const Stream.empty(),
                              controller: _nameController,
                              onChanged: (val) {},
                              label: context.tr.name,
                              keyboardType: TextInputType.name,
                              nextAction: TextInputAction.next,
                            ),
                            hGap15,
                            CustomFormField(
                              stream: const Stream.empty(),
                              controller: _emailController,
                              onChanged: (val) {},
                              label: context.tr.email,
                              keyboardType: TextInputType.emailAddress,
                              nextAction: TextInputAction.next,
                            ),
                            hGap15,
                            CustomFormField(
                              stream: const Stream.empty(),
                              controller: _phoneController,
                              onChanged: (val) {},
                              label: context.tr.phoneNumber,
                              keyboardType: TextInputType.phone,
                              nextAction: TextInputAction.next,
                            ),
                            hGap15,
                            CustomFormField(
                              stream: const Stream.empty(),
                              controller: _subjectController,
                              onChanged: (val) {},
                              label: context.tr.subject,
                              keyboardType: TextInputType.text,
                              nextAction: TextInputAction.next,
                            ),
                            hGap15,
                            CustomFormField(
                              stream: const Stream.empty(),
                              controller: _messageController,
                              onChanged: (val) {},
                              label: context.tr.comment,
                              keyboardType: TextInputType.multiline,
                              maxLines: 4,
                              nextAction: TextInputAction.done,
                            ),
                            hGap35,
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: state.maybeWhen(
                                  contactUsLoading: () => null,
                                  orElse: () => () {
                                    if (_nameController.text.isEmpty ||
                                        _emailController.text.isEmpty ||
                                        _phoneController.text.isEmpty ||
                                        _subjectController.text.isEmpty ||
                                        _messageController.text.isEmpty) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            context.tr.pleaseFillAllFields,
                                          ),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                      return;
                                    }
                                    context
                                        .read<TechnicalSupportCubit>()
                                        .contactUs(
                                          ContactUsRequestBody(
                                            name: _nameController.text,
                                            email: _emailController.text,
                                            phone: _phoneController.text,
                                            subject: _subjectController.text,
                                            message: _messageController.text,
                                          ),
                                        );
                                  },
                                ),
                                child: state.maybeWhen(
                                  contactUsLoading: () => const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  ),
                                  orElse: () => Text(
                                    context.tr.send,
                                  ),
                                ),
                              ),
                            ),
                            hGap35,
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
