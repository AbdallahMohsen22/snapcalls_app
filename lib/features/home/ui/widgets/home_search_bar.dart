import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/generated/assets.dart';

class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.grey.shade200),
      ),
      //padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: TextField(
        textAlign: TextAlign.right, // Arabic
        decoration: InputDecoration(
          hintText: context.tr.searchFor, // "Search for..."
          border: InputBorder.none,
          prefixIcon: Padding(
            padding:  EdgeInsets.symmetric(horizontal: 10.w),
            child: SvgPicture.asset(Assets.svgsSearch),
          ),
          prefixIconConstraints: BoxConstraints(
            minWidth: 20.w,
            minHeight: 20.h,
          ),
          contentPadding: EdgeInsets.symmetric(vertical: 12.h,),
        ),
      ),
    );
  }
}
