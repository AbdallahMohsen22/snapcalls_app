import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/features/booking/ui/widgets/experience_option.dart';
import 'package:snapcalls_app/features/booking/ui/widgets/thank_you_for_your_time_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HowWasExperienceDialog extends StatefulWidget {
  const HowWasExperienceDialog({super.key});

  @override
  State<HowWasExperienceDialog> createState() => _HowWasExperienceDialogState();
}

class _HowWasExperienceDialogState extends State<HowWasExperienceDialog> {
  String? selectedOption;

  @override
  Widget build(BuildContext context) {
    final screenHeight = ScreenUtil().screenHeight;
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Dialog(
          insetPadding: EdgeInsets.symmetric(
            horizontal: 10.w,
            vertical: screenHeight / 7,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.primaryWhite,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Padding(
              padding: EdgeInsets.all(16.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    context.tr.how_was_your_experience_with_us,
                    style: CustomTextStyle.kTextStyleF16.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  hGap25,
                  Center(
                    child: RatingBar.builder(
                      itemSize: 30.sp,
                      minRating: 1,
                      itemBuilder: (context, _) => const Icon(
                        Icons.star,
                        color: AppColors.secondaryGold,
                      ),
                      onRatingUpdate: (value) {},
                    ),
                  ),
                  hGap25,
                  Row(
                    children: [
                      Expanded(
                        child: ExperienceOption(
                          label: context.tr.very_good,
                          icon: FontAwesomeIcons.handsClapping,
                          isSelected: selectedOption == "very_good",
                          onTap: () => setState(() {
                            selectedOption = "very_good";
                          }),
                        ),
                      ),
                      wGap10,
                      Expanded(
                        child: ExperienceOption(
                          label: context.tr.excellent,
                          icon: FontAwesomeIcons.faceGrinHearts,
                          isSelected: selectedOption == "excellent",
                          onTap: () => setState(() {
                            selectedOption = "excellent";
                          }),
                        ),
                      ),
                    ],
                  ),
                  hGap15,
                  Row(
                    children: [
                      Expanded(
                        child: ExperienceOption(
                          label: context.tr.good,
                          icon: FontAwesomeIcons.faceSmile,
                          isSelected: selectedOption == "good",
                          onTap: () => setState(() {
                            selectedOption = "good";
                          }),
                        ),
                      ),
                      wGap10,
                      Expanded(
                        child: ExperienceOption(
                          label: context.tr.bad,
                          icon: FontAwesomeIcons.faceSadCry,
                          isSelected: selectedOption == "bad",
                          onTap: () => setState(() {
                            selectedOption = "bad";
                          }),
                        ),
                      ),
                    ],
                  ),
                  hGap25,
                  CustomFormField(
                    stream: const Stream.empty(),
                    hint: context.tr.comment,
                    maxLines: 4,
                    keyboardType: TextInputType.multiline,
                    onChanged: (value) {},
                  ),
                  hGap25,
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            context.pop();
                            showDialog(
                              context: context,
                              builder: (context) =>
                                  const ThanksForYourTimeDialog(),
                            );
                          },
                          child: Text(context.tr.submit),
                        ),
                      ),
                      wGap10,
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            elevation: 0,
                            side: BorderSide(color: AppColors.grey.shade200),
                            backgroundColor: AppColors.grey.shade50,
                            foregroundColor: AppColors.grey,
                          ),
                          onPressed: () {
                            context.pushNamedAndRemoveUntil(
                              bottomNavBarPageRoute,
                              predicate: (route) => false,
                            );
                          },
                          child: Text(context.tr.cancel),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
