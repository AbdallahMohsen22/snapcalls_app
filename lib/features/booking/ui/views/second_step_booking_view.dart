import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:snapcalls_app/features/booking/ui/widgets/booking_step_header.dart';
import 'package:snapcalls_app/features/booking/ui/widgets/google_maps_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SecondStepBookingView extends StatelessWidget {
  const SecondStepBookingView({super.key});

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
                      currentStepTitle: context.tr.second_step,
                      title: context.tr.select_location,
                      currentStep: 1,
                    ),
                    const GoogleMapsWidget(),
                    hGap100,
                    Row(
                      children: [
                        TextButton(
                          onPressed: () {},
                          child: Text(context.tr.cancel),
                        ),
                        const Spacer(),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              context.pushNamed(thirdBookingPageRoute);
                            },
                            child: Text(context.tr.next),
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
