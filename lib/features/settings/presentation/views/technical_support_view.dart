import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_form_field.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:snapcalls_app/core/shared/widgets/gaps.dart';
import 'package:snapcalls_app/core/theme/app_colors.dart';
import 'package:snapcalls_app/core/theme/app_text_styles.dart';
import 'package:snapcalls_app/core/utils/dimensions.dart';
import 'package:snapcalls_app/generated/assets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:snapcalls_app/cubits/technical_support_cubit/technical_support_cubit.dart';
import 'package:snapcalls_app/cubits/technical_support_cubit/technical_support_state.dart';
import 'package:snapcalls_app/features/settings/data/models/technical_support_response_model.dart';
import 'package:skeletonizer/skeletonizer.dart';

class TechnicalSupportView extends StatelessWidget {
  const TechnicalSupportView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                            onChanged: (name) {},
                            label: context.tr.name,
                            keyboardType: TextInputType.name,
                            nextAction: TextInputAction.next,
                          ),
                          hGap15,
                          CustomFormField(
                            stream: const Stream.empty(),
                            onChanged: (phone) {},
                            label: context.tr.phoneNumber,
                            keyboardType: TextInputType.phone,
                            nextAction: TextInputAction.next,
                          ),
                          hGap15,
                          CustomFormField(
                            stream: const Stream.empty(),
                            onChanged: (address) {},
                            label: context.tr.address,
                            keyboardType: TextInputType.streetAddress,
                            nextAction: TextInputAction.next,
                          ),
                          hGap15,
                          CustomFormField(
                            stream: const Stream.empty(),
                            onChanged: (comment) {},
                            label: context.tr.comment,
                            keyboardType: TextInputType.text,
                            nextAction: TextInputAction.done,
                          ),
                          hGap35,
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {},
                              child: Text(
                                "اتصال",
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
    );
  }
}
