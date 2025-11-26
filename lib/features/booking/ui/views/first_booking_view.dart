import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/shared/widgets/checkbox_item.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_btn.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:snapcalls_app/features/booking/ui/widgets/booking_details_section.dart';
import 'package:snapcalls_app/features/booking/ui/widgets/booking_step_header.dart';
import 'package:snapcalls_app/features/booking/ui/widgets/discount_container.dart';
import 'package:snapcalls_app/features/booking/ui/widgets/payment_details_section.dart';
import 'package:snapcalls_app/features/booking/ui/widgets/request_schedule_section.dart';
import 'package:snapcalls_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FirstStepBookingView extends StatefulWidget {
  const FirstStepBookingView({super.key});

  @override
  State<FirstStepBookingView> createState() => _FirstStepBookingViewState();
}

class _FirstStepBookingViewState extends State<FirstStepBookingView> {
  bool requestScheduleActive = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            const CustomSliverAppBar(),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: Dimensions.p16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BookingStepHeader(
                      currentStepTitle: context.tr.first_step,
                      title: context.tr.complete_booking,
                      currentStep: 0,
                    ),

                    const PaymentDetailsSection(),
                    hGap35,

                    const BankingDetailsSection(),
                    hGap35,

                    if (requestScheduleActive) ...[
                      const RequestScheduleSection(),
                      hGap35,
                    ],

                    const DiscountContainer(
                      leadingIcon: Assets.svgsRefresh,
                    ),
                    hGap15,

                    const DiscountContainer(
                      leadingIcon: Assets.svgsExplanationMark,
                    ),
                    hGap35,

                    CheckBoxItem(
                      title: context.tr.requestSchedule,
                      onChanged: (val) {
                        setState(() => requestScheduleActive = val);
                      },
                    ),

                    CheckBoxItem(
                      title:
                          '${context.tr.i_agree_on}\t${context.tr.terms_and_conditions}',
                    ),
                    hGap35,
                    Row(
                      children: [
                        TextButton(
                          onPressed: () {},
                          child: Text(context.tr.cancel),
                        ),
                        const Spacer(),
                        Expanded(
                          child:  CustomBtn(
                            label: context.tr.next,
                            onPressed: () => context.pushNamed(secondBookingPageRoute),
                          ),
                        ),

                      ],
                    ),
                    hGap35,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
