import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:snapcalls_app/core/theme/app_colors.dart';
import 'package:snapcalls_app/features/home/ui/dialogs/add_simple_contact_dialog.dart';
import 'package:snapcalls_app/generated/assets.dart';

class VideoCallAndVoiceCall extends StatefulWidget {
  const VideoCallAndVoiceCall({super.key});

  @override
  State<VideoCallAndVoiceCall> createState() => _VideoCallAndVoiceCallState();
}

class _VideoCallAndVoiceCallState extends State<VideoCallAndVoiceCall> {

  int selectedIndex = 0;
  final List<String> categories = [Assets.svgsVideoCall, Assets.svgsVoiceCall,];

  @override
  Widget build(BuildContext context) {


    return SizedBox(
      height: 40.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length + 1, // +1 for "+" button
        separatorBuilder: (context, index) => SizedBox(width: 8.w),
        itemBuilder: (context, index) {
          if(index == categories.length) {
            return GestureDetector(
              onTap: () {
                showDialog(context: context, builder: (context) => const AddSimpleContactDialog());
              },
              child: Container(
                width: 40.w,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.primaryColor),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: const Icon(Icons.add, color: AppColors.primaryColor),
              ),
            );
          }
          final isSelected = selectedIndex == index;
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
            child: SvgPicture.asset(
              categories[index],
              height: 40.h,
            ),
          );
        },
      ),
    );
  }
}
