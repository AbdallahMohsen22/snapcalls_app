import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/core.dart';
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
    return GlassCard(
      onTap: _openAddContactDialog,
      padding: EdgeInsets.all(14.r),
      child: Row(
        children: [
          Container(
            width: 44.r,
            height: 44.r,
            decoration: BoxDecoration(
              gradient: AppColors.accentGradient,
              borderRadius: BorderRadius.circular(14.r),
              boxShadow: [
                BoxShadow(
                  color: AppColors.accentPurple.withValues(alpha: 0.35),
                  blurRadius: 14,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(
              Icons.person_add_alt_1_rounded,
              color: AppColors.textPrimary,
              size: 22.sp,
            ),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Text(
              context.tr.addToContacts,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 15.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const IconBadge(icon: Icons.add_rounded, size: 34, circle: true),
        ],
      ),
    );
  }
}
