import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/cubits/language_cubit/language_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class LanguageSelectionDialog extends StatelessWidget {
  const LanguageSelectionDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final languageCubit = context.read<LanguageCubit>();
    final currentLocale = languageCubit.state.locale;

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      backgroundColor: AppColors.primaryWhite,
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              context.tr.change_language,
              style: CustomTextStyle.kTextStyleF16.copyWith(
                color: AppColors.primaryColor,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 24.h),
            
            // Language Options
            _buildLanguageOption(
              context: context,
              languageCode: 'ar',
              languageName: 'العربية',
              currentLocale: currentLocale,
              onTap: () {
                languageCubit.setLanguage(const Locale('ar'));
                Navigator.of(context).pop();
              },
            ),
            SizedBox(height: 12.h),
            _buildLanguageOption(
              context: context,
              languageCode: 'en',
              languageName: 'English',
              currentLocale: currentLocale,
              onTap: () {
                languageCubit.setLanguage(const Locale('en'));
                Navigator.of(context).pop();
              },
            ),
            SizedBox(height: 12.h),
            _buildLanguageOption(
              context: context,
              languageCode: 'sv',
              languageName: 'Svenska',
              currentLocale: currentLocale,
              onTap: () {
                languageCubit.setLanguage(const Locale('sv'));
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageOption({
    required BuildContext context,
    required String languageCode,
    required String languageName,
    required Locale currentLocale,
    required VoidCallback onTap,
  }) {
    final isSelected = currentLocale.languageCode == languageCode;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryColor.withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: isSelected
                ? AppColors.primaryColor
                : AppColors.greyColor.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                languageName,
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  color: isSelected
                      ? AppColors.primaryColor
                      : AppColors.black,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check_circle,
                color: AppColors.primaryColor,
                size: 20.r,
              ),
          ],
        ),
      ),
    );
  }
}

