import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/generated/assets.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:snapcalls_app/core/resources/api/debouncer.dart';
import 'package:snapcalls_app/cubits/contacts_cubit/contacts_cubit.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart';
import 'package:snapcalls_app/cubits/users_cubit/users_cubit.dart';

class HomeSearchBar extends StatefulWidget {
  const HomeSearchBar({super.key});

  @override
  State<HomeSearchBar> createState() => _HomeSearchBarState();
}

class _HomeSearchBarState extends State<HomeSearchBar> {
  final Debouncer _debouncer = Debouncer(const Duration(milliseconds: 500));
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    _debouncer.reset();
    super.dispose();
  }

  void _onSearch(String query) {
    _debouncer.call(() {
      if (!mounted) return;
      context.read<ContactsCubit>().searchContacts(query);
      context.read<UsersCubit>().searchUsers(query);
      context.read<ScheduledCubit>().searchScheduledCalls(query);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: TextField(
        controller: _controller,
        onChanged: _onSearch,
        style: CustomTextStyle.kTextStyleF14,
        textAlign: context.isArabic ? TextAlign.right : TextAlign.left,
        decoration: InputDecoration(
          hintText: context.tr.searchFor,
          filled: false,
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          prefixIcon: Padding(
            padding: EdgeInsets.symmetric(horizontal: 14.w),
            child: SvgPicture.asset(
              Assets.svgsSearch,
              colorFilter: const ColorFilter.mode(
                AppColors.textMuted,
                BlendMode.srcIn,
              ),
            ),
          ),
          prefixIconConstraints: BoxConstraints(
            minWidth: 20.w,
            minHeight: 20.h,
          ),
          contentPadding: EdgeInsets.symmetric(vertical: 15.h),
          suffixIcon: ValueListenableBuilder<TextEditingValue>(
            valueListenable: _controller,
            builder: (context, value, child) {
              if (value.text.isEmpty) return const SizedBox.shrink();
              return GestureDetector(
                onTap: () {
                  _controller.clear();
                  _onSearch("");
                },
                child: Icon(
                  Icons.close,
                  color: AppColors.greyColor,
                  size: 20.sp,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
