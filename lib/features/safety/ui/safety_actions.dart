import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/cubits/blocked_users_cubit/blocked_users_cubit.dart';
import 'package:snapcalls_app/features/safety/data/models/blocked_user_model.dart';
import 'package:snapcalls_app/features/safety/data/models/report_request_body.dart';
import 'package:snapcalls_app/features/safety/data/safety_repository.dart';

/// Readable message for a failed safety request.
String safetyErrorMessage(BuildContext context, Object? error) {
  if (error is DioException) {
    final data = error.response?.data;
    if (data is Map && data['message'] is String) return data['message'];
  }
  return context.tr.ErrorWidgets_errorOccurred;
}

/// Asks for confirmation, then blocks [user]. Returns true when blocked.
Future<bool> confirmAndBlockUser(
  BuildContext context,
  BlockedUserModel user,
) async {
  final name = (user.name?.trim().isNotEmpty ?? false)
      ? user.name!.trim()
      : context.tr.defaultUserName;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AppDialog(
      title: dialogContext.tr.blockConfirmTitle(name),
      icon: Icon(Icons.block_rounded, color: AppColors.reject, size: 22.r),
      actions: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              style: OutlinedButton.styleFrom(
                minimumSize: Size.fromHeight(48.h),
                shape: const StadiumBorder(),
              ),
              child: Text(dialogContext.tr.cancel),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: GradientButton(
              label: dialogContext.tr.blockUser,
              color: AppColors.reject,
              height: 48,
              onPressed: () => Navigator.pop(dialogContext, true),
            ),
          ),
        ],
      ),
      child: Text(
        dialogContext.tr.blockConfirmMessage,
        style: TextStyle(
          color: AppColors.textSecondary,
          fontSize: 14.sp,
          height: 1.5,
        ),
      ),
    ),
  );
  if (confirmed != true || !context.mounted) return false;

  final error = await context.read<BlockedUsersCubit>().block(user);
  if (!context.mounted) return error == null;
  if (error == null) {
    context.showSuccessSnackBar(context.tr.userBlocked(name));
    return true;
  }
  context.showErrorSnackBar(safetyErrorMessage(context, error));
  return false;
}

/// Unblocks [userId]. Returns true when unblocked.
Future<bool> unblockUser(
  BuildContext context, {
  required int userId,
  String? name,
}) async {
  final error = await context.read<BlockedUsersCubit>().unblock(userId);
  if (!context.mounted) return error == null;
  final displayName = (name?.trim().isNotEmpty ?? false)
      ? name!.trim()
      : context.tr.defaultUserName;
  if (error == null) {
    context.showSuccessSnackBar(context.tr.userUnblocked(displayName));
    return true;
  }
  context.showErrorSnackBar(safetyErrorMessage(context, error));
  return false;
}

/// ⋮ menu with "Report user" and "Block user" / "Unblock" for [user].
class SafetyMenuButton extends StatelessWidget {
  const SafetyMenuButton({required this.user, super.key});

  final BlockedUserModel user;

  @override
  Widget build(BuildContext context) {
    final isBlocked = context.select<BlockedUsersCubit, bool>(
      (cubit) => cubit.state.isBlocked(user.id),
    );
    return PopupMenuButton<String>(
      tooltip: context.tr.moreOptions,
      icon: Icon(
        Icons.more_vert_rounded,
        color: AppColors.textPrimary,
        size: 22.sp,
      ),
      onSelected: (value) {
        switch (value) {
          case 'report':
            ReportSheet.show(context, user: user);
          case 'block':
            confirmAndBlockUser(context, user);
          case 'unblock':
            unblockUser(context, userId: user.id, name: user.name);
        }
      },
      itemBuilder: (context) => [
        _item('report', Icons.flag_outlined, context.tr.reportUser),
        isBlocked
            ? _item('unblock', Icons.lock_open_rounded, context.tr.unblockUser)
            : _item(
                'block',
                Icons.block_rounded,
                context.tr.blockUser,
                destructive: true,
              ),
      ],
    );
  }

  PopupMenuItem<String> _item(
    String value,
    IconData icon,
    String label, {
    bool destructive = false,
  }) {
    final color = destructive ? AppColors.reject : AppColors.textPrimary;
    return PopupMenuItem<String>(
      value: value,
      child: Row(
        children: [
          Icon(icon, color: color, size: 20.sp),
          SizedBox(width: 12.w),
          Text(label, style: TextStyle(color: color)),
        ],
      ),
    );
  }
}

/// Bottom sheet to report a user, or one of their messages.
class ReportSheet extends StatefulWidget {
  const ReportSheet._({required this.user, this.messageId, this.chatId});

  final BlockedUserModel user;
  final int? messageId;
  final int? chatId;

  /// Returns true when a report was sent.
  static Future<bool> show(
    BuildContext context, {
    required BlockedUserModel user,
    int? messageId,
    int? chatId,
  }) async {
    final sent = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: false,
      backgroundColor: Colors.transparent,
      builder: (_) => BlocProvider.value(
        value: context.read<BlockedUsersCubit>(),
        child: ReportSheet._(user: user, messageId: messageId, chatId: chatId),
      ),
    );
    return sent ?? false;
  }

  @override
  State<ReportSheet> createState() => _ReportSheetState();
}

class _ReportSheetState extends State<ReportSheet> {
  String? _reason;
  bool _alsoBlock = false;
  bool _sending = false;
  final _details = TextEditingController();

  @override
  void dispose() {
    _details.dispose();
    super.dispose();
  }

  List<(String, String)> _reasons(BuildContext context) => [
    ('spam', context.tr.reportReasonSpam),
    ('harassment', context.tr.reportReasonHarassment),
    ('inappropriate', context.tr.reportReasonInappropriate),
    ('impersonation', context.tr.reportReasonImpersonation),
    ('other', context.tr.reportReasonOther),
  ];

  Future<void> _submit() async {
    final reason = _reason;
    if (reason == null) return;
    setState(() => _sending = true);
    try {
      await di<SafetyRepository>().report(
        ReportRequestBody(
          reportedUserId: widget.user.id,
          reason: reason,
          details: _details.text.trim().isEmpty ? null : _details.text.trim(),
          messageId: widget.messageId,
          chatId: widget.chatId,
        ),
      );
      if (_alsoBlock && mounted) {
        await context.read<BlockedUsersCubit>().block(widget.user);
      }
      if (!mounted) return;
      context.showSuccessSnackBar(context.tr.reportSent);
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _sending = false);
      context.showErrorSnackBar(safetyErrorMessage(context, e));
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMessage = widget.messageId != null;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        top: false,
        minimum: EdgeInsets.all(10.r),
        child: Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.85,
          ),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.cardElevated, AppColors.surface],
            ),
            borderRadius: BorderRadius.circular(28.r),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(20.w, 10.h, 20.w, 20.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 40.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: AppColors.borderStrong,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  ),
                ),
                SizedBox(height: 14.h),
                Row(
                  children: [
                    const IconBadge(
                      icon: Icons.flag_outlined,
                      color: AppColors.reject,
                      size: 40,
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Text(
                        isMessage
                            ? context.tr.reportMessage
                            : context.tr.reportUser,
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                Text(
                  context.tr.reportSubtitle,
                  style: TextStyle(color: AppColors.textMuted, fontSize: 13.sp),
                ),
                SizedBox(height: 16.h),
                RadioGroup<String>(
                  groupValue: _reason,
                  onChanged: (value) => setState(() => _reason = value),
                  child: Column(
                    children: [
                      for (final (value, label) in _reasons(context))
                        RadioListTile<String>(
                          value: value,
                          contentPadding: EdgeInsets.zero,
                          dense: true,
                          title: Text(
                            label,
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 14.sp,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                SizedBox(height: 8.h),
                CustomFormField(
                  controller: _details,
                  hintText: context.tr.reportDetailsHint,
                  minLines: 2,
                  maxLines: 4,
                  maxLength: 500,
                ),
                CheckboxListTile(
                  value: _alsoBlock,
                  onChanged: (value) =>
                      setState(() => _alsoBlock = value ?? false),
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(
                    context.tr.reportAlsoBlock,
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
                SizedBox(height: 12.h),
                GradientButton(
                  label: context.tr.reportSubmit,
                  color: AppColors.reject,
                  isLoading: _sending,
                  onPressed: _reason == null || _sending ? null : _submit,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
