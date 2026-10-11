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

    return AppDialog(
      title: context.tr.change_language,
      icon: Icon(Icons.language, color: AppColors.primaryColor, size: 20.r),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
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

    return Tooltip(
      message: languageName,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(Dimensions.r12),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primaryColor.withValues(alpha: 0.08)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(Dimensions.r12),
            border: Border.all(
              color: isSelected ? AppColors.primaryColor : AppColors.cardBorder,
              width: isSelected ? 1.5 : 1,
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
                        : AppColors.textPrimary,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ),
              if (isSelected)
                Icon(
                  Icons.check_circle,
                  color: AppColors.primaryColor,
                  size: 20.r,
                )
              else
                Icon(
                  Icons.circle_outlined,
                  color: AppColors.borderStrong,
                  size: 20.r,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
