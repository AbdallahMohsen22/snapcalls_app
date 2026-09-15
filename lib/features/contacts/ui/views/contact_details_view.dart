import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_state.dart'
    as calls_state;
import 'package:snapcalls_app/cubits/chat_cubit/chat_cubit.dart';
import 'package:snapcalls_app/cubits/chat_cubit/chat_state.dart'
    as chat_state;
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart';
import 'package:snapcalls_app/features/contacts/data/models/get_all_contacts_response_model.dart';
import 'package:snapcalls_app/features/home/ui/dialogs/schedule_call_dialog.dart';

class ContactDetailsView extends StatelessWidget {
  const ContactDetailsView({required this.contact, super.key});

  final ContactModel contact;

  String _avatarUrl() {
    final avatar = contact.avatar;
    if (avatar == null || avatar.isEmpty) return "";
    return avatar.startsWith('http')
        ? avatar
        : "https://snapcall.coddiv.com/$avatar";
  }

  void _showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: AppColors.errorColor),
    );
  }

  Future<void> _openScheduleDialog(BuildContext context) async {
    final result = await showDialog(
      context: context,
      builder: (dialogContext) => BlocProvider(
        create: (context) => di<ScheduledCubit>(),
        child: ScheduleCallDialog(receiverId: contact.userId),
      ),
    );
    if (result == true && context.mounted) {
      context.read<ScheduledCubit>().getScheduledCalls(isRefresh: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => di<CallsCubit>()),
        BlocProvider(create: (context) => di<ChatCubit>()),
      ],
      child: Scaffold(
        backgroundColor: AppColors.grey.shade50,
        appBar: AppBar(
          backgroundColor: AppColors.primaryWhite,
          elevation: 0,
          centerTitle: true,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: AppColors.black,
              size: 18.sp,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            context.tr.contactDetailsTitle,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.black,
            ),
          ),
        ),
        body: MultiBlocListener(
          listeners: [
            BlocListener<CallsCubit, calls_state.CallsState>(
              listener: (context, state) {
                state.maybeWhen(
                  startCallSuccess: (callSession) {
                    context.pushNamed(
                      videoCallPageRoute,
                      arguments: {
                        'callSession': callSession,
                        'isVideoCall': callSession.type == 'video',
                      },
                    );
                  },
                  startCallError: (message) => _showError(context, message),
                  orElse: () {},
                );
              },
            ),
            BlocListener<ChatCubit, chat_state.ChatState>(
              listener: (context, state) {
                state.maybeWhen(
                  createChatSuccess: (chat) {
                    context.pushNamed(
                      chatPageRoute,
                      arguments: {'chat': chat},
                    );
                  },
                  createChatError: (message) => _showError(context, message),
                  orElse: () {},
                );
              },
            ),
          ],
          child: BlocBuilder<CallsCubit, calls_state.CallsState>(
            builder: (context, callsState) {
              final isCalling = callsState.maybeMap(
                startCallLoading: (_) => true,
                orElse: () => false,
              );

              return BlocBuilder<ChatCubit, chat_state.ChatState>(
                builder: (context, chatState) {
                  final isCreatingChat = chatState.maybeMap(
                    createChatLoading: (_) => true,
                    orElse: () => false,
                  );
                  final isBusy = isCalling || isCreatingChat;

                  return Stack(
                    children: [
                      SingleChildScrollView(
                        padding: EdgeInsets.fromLTRB(
                          16.w,
                          20.h,
                          16.w,
                          32.h,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _buildHeaderCard(),
                            SizedBox(height: 20.h),
                            _buildActionsRow(context, isBusy: isBusy),
                            SizedBox(height: 24.h),
                            _buildInfoSection(context),
                          ],
                        ),
                      ),
                      if (isBusy)
                        Container(
                          color: AppColors.black.withValues(alpha: 0.15),
                          child: Center(
                            child: CircularProgressIndicator(
                              color: AppColors.primaryColor,
                            ),
                          ),
                        ),
                    ],
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderCard() {
    final avatarUrl = _avatarUrl();
    final initial = contact.name.trim().isNotEmpty
        ? contact.name.trim()[0].toUpperCase()
        : "?";

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 28.h, horizontal: 16.w),
      decoration: BoxDecoration(
        color: AppColors.primaryWhite,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 88.r,
            height: 88.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primaryColor.withValues(alpha: 0.1),
              border: Border.all(
                color: AppColors.primaryColor.withValues(alpha: 0.15),
                width: 3,
              ),
            ),
            child: ClipOval(
              child: avatarUrl.isEmpty
                  ? Center(
                      child: Text(
                        initial,
                        style: TextStyle(
                          fontSize: 30.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    )
                  : CachedNetworkImageWrapper(
                      imageUrl: avatarUrl,
                      height: 88.r,
                      width: 88.r,
                      fit: BoxFit.cover,
                      useAvatarPlaceholder: true,
                    ),
            ),
          ),
          SizedBox(height: 14.h),
          Text(
            contact.name,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.black,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          if (contact.phone.isNotEmpty) ...[
            SizedBox(height: 4.h),
            Text(
              contact.phone,
              style: TextStyle(
                fontSize: 13.sp,
                color: AppColors.grey.shade400,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildActionsRow(BuildContext context, {required bool isBusy}) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 8.w),
      decoration: BoxDecoration(
        color: AppColors.primaryWhite,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _ContactAction(
            icon: Icons.chat_bubble_rounded,
            label: context.tr.chat,
            color: AppColors.primaryColor,
            onTap: isBusy
                ? null
                : () {
                    context.read<ChatCubit>().createChat(
                      participantIds: [contact.userId],
                      description: context.tr.privateChatDescription,
                    );
                  },
          ),
          _ContactAction(
            icon: Icons.call_rounded,
            label: context.tr.audioType,
            color: AppColors.accentGreen,
            onTap: isBusy
                ? null
                : () {
                    context.read<CallsCubit>().startCallSession(
                      receiverId: contact.userId,
                      receiverName: contact.name,
                      receiverAvatar: contact.avatar,
                      type: 'audio',
                    );
                  },
          ),
          _ContactAction(
            icon: Icons.videocam_rounded,
            label: context.tr.video,
            color: AppColors.infoColor,
            onTap: isBusy
                ? null
                : () {
                    context.read<CallsCubit>().startCallSession(
                      receiverId: contact.userId,
                      receiverName: contact.name,
                      receiverAvatar: contact.avatar,
                      type: 'video',
                    );
                  },
          ),
          _ContactAction(
            icon: Icons.event_available_rounded,
            label: context.tr.scheduleShort,
            color: AppColors.warningColor,
            onTap: isBusy ? null : () => _openScheduleDialog(context),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection(BuildContext context) {
    final hasEmail = contact.email != null && contact.email!.isNotEmpty;
    final hasNotes = contact.notes != null && contact.notes!.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr.contactInformation,
          style: TextStyle(
            fontSize: 15.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryColor,
          ),
        ),
        SizedBox(height: 10.h),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            color: AppColors.primaryWhite,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: AppColors.grey.shade100),
          ),
          child: Column(
            children: [
              _buildInfoRow(Icons.phone_rounded, context.tr.phone, contact.phone),
              if (hasEmail) ...[
                Divider(height: 24.h, color: AppColors.grey.shade100),
                _buildInfoRow(
                  Icons.email_rounded,
                  context.tr.email,
                  contact.email!,
                ),
              ],
              if (hasNotes) ...[
                Divider(height: 24.h, color: AppColors.grey.shade100),
                _buildInfoRow(
                  Icons.sticky_note_2_rounded,
                  context.tr.notes,
                  contact.notes!,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18.sp, color: AppColors.grey.shade400),
        SizedBox(width: 10.w),
        Text(
          label,
          style: TextStyle(fontSize: 13.sp, color: AppColors.grey.shade500),
        ),
        const Spacer(),
        Flexible(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.black,
            ),
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }
}

class _ContactAction extends StatelessWidget {
  const _ContactAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isDisabled = onTap == null;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 52.r,
              height: 52.r,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: color.withValues(alpha: isDisabled ? 0.05 : 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: isDisabled ? AppColors.grey.shade300 : color,
                size: 22.sp,
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              label,
              style: TextStyle(
                fontSize: 11.5.sp,
                fontWeight: FontWeight.w600,
                color: isDisabled ? AppColors.grey.shade300 : AppColors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
