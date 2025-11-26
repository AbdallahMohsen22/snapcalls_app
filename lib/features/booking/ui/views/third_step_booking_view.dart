import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:snapcalls_app/features/booking/ui/widgets/booking_step_header.dart';
import 'package:snapcalls_app/features/booking/ui/widgets/buyer_information_section.dart';
import 'package:snapcalls_app/features/booking/ui/widgets/google_maps_widget.dart';
import 'package:snapcalls_app/features/booking/ui/widgets/how_was_experience_dialog.dart';
import 'package:snapcalls_app/features/booking/ui/widgets/seller_phone_section.dart';
import 'package:snapcalls_app/features/booking/ui/widgets/total_service_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ThirdStepBookingView extends StatelessWidget {
  const ThirdStepBookingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            CustomScrollView(
              slivers: [
                const CustomSliverAppBar(),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: Dimensions.p16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        BookingStepHeader(
                          currentStepTitle: context.tr.third_step,
                          title: context.tr.data_review,
                          currentStep: 2,
                        ),
                        hGap35,
                        const SellerPhoneSection(),
                        hGap20,
                        const BuyerInformationSection(),
                        hGap20,
                        const TotalServiceContainer(),
                        hGap20,
                        const GoogleMapsWidget(),
                        hGap20,
                        Row(
                          children: [
                            TextButton(
                              onPressed: () {
                                context.pushNamedAndRemoveUntil(
                                  bottomNavBarPageRoute,
                                  predicate: (route) => false,
                                );
                              },
                              child: Text(context.tr.cancel),
                            ),
                            const Spacer(),
                            Expanded(
                              flex: 2,
                              child: ElevatedButton(
                                onPressed: () {
                                  showDialog(
                                    barrierDismissible: false,
                                    context: context,
                                    builder: (context) =>
                                        const HowWasExperienceDialog(),
                                  );
                                },
                                child: Text(context.tr.confirm),
                              ),
                            ),
                          ],
                        ),
                        hGap20,
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
