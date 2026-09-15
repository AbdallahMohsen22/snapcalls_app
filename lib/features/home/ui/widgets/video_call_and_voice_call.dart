import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/theme/app_colors.dart';
import 'package:snapcalls_app/cubits/contact_categories_cubit/contact_categories_cubit.dart';
import 'package:snapcalls_app/cubits/contacts_cubit/contacts_cubit.dart';
import 'package:snapcalls_app/features/home/ui/dialogs/add_contact_with_image_dialog.dart';

class VideoCallAndVoiceCall extends StatefulWidget {
  const VideoCallAndVoiceCall({super.key});

  @override
  State<VideoCallAndVoiceCall> createState() => _VideoCallAndVoiceCallState();
}

class _VideoCallAndVoiceCallState extends State<VideoCallAndVoiceCall> {
  Future<void> _openAddContactDialog() async {
    final result = await showDialog(
      context: context,
      builder: (context) => const AddContactWithImageDialog(),
    );
    if (result == true && mounted) {
      await Future.wait([
        context.read<ContactCategoriesCubit>().getContactCategories(
          isRefresh: true,
        ),
        context.read<ContactsCubit>().getAllContacts(isRefresh: true),
      ]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40.h,
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: Tooltip(
          message: context.tr.addToContacts,
          child: InkWell(
            onTap: _openAddContactDialog,
            borderRadius: BorderRadius.circular(8.r),
            child: Container(
              width: 40.w,
              height: 40.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.primaryColor),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: const Icon(Icons.add, color: AppColors.primaryColor),
            ),
          ),
        ),
      ),
    );
  }
}
