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
  final _commentController = TextEditingController();

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _submit() {
    context.pop();
    showDialog(
      context: context,
      builder: (context) => const ThanksForYourTimeDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppDialog(
      title: context.tr.how_was_your_experience_with_us,
      actions: AppDialogActions(
        confirmLabel: context.tr.submit,
        onConfirm: _submit,
        cancelLabel: context.tr.cancel,
        onCancel: () => Navigator.pop(context),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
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
          SizedBox(height: 20.h),
          Row(
            children: [
              Expanded(
                child: ExperienceOption(
                  label: context.tr.very_good,
                  icon: FontAwesomeIcons.handsClapping,
                  isSelected: selectedOption == "very_good",
                  onTap: () => setState(() => selectedOption = "very_good"),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: ExperienceOption(
                  label: context.tr.excellent,
                  icon: FontAwesomeIcons.faceGrinHearts,
                  isSelected: selectedOption == "excellent",
                  onTap: () => setState(() => selectedOption = "excellent"),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              Expanded(
                child: ExperienceOption(
                  label: context.tr.good,
                  icon: FontAwesomeIcons.faceSmile,
                  isSelected: selectedOption == "good",
                  onTap: () => setState(() => selectedOption = "good"),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: ExperienceOption(
                  label: context.tr.bad,
                  icon: FontAwesomeIcons.faceSadCry,
                  isSelected: selectedOption == "bad",
                  onTap: () => setState(() => selectedOption = "bad"),
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          AppFieldLabel(context.tr.comment),
          SizedBox(height: 8.h),
          CustomFormField(
            controller: _commentController,
            hintText: context.tr.comment,
            maxLines: 4,
            keyboardType: TextInputType.multiline,
            textCapitalization: TextCapitalization.sentences,
          ),
        ],
      ),
    );
  }
}
