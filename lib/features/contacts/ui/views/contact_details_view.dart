import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:share_plus/share_plus.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_state.dart'
    as calls_state;
import 'package:snapcalls_app/cubits/chat_cubit/chat_cubit.dart';
import 'package:snapcalls_app/cubits/chat_cubit/chat_state.dart' as chat_state;
import 'package:snapcalls_app/cubits/users_cubit/users_cubit.dart';
import 'package:snapcalls_app/cubits/users_cubit/users_state.dart'
    as users_state;
import 'package:snapcalls_app/features/calls/ui/widgets/call_start_options_dialog.dart';
import 'package:snapcalls_app/features/contacts/data/models/get_all_contacts_response_model.dart';
import 'package:snapcalls_app/features/home/data/models/get_all_users_response_model.dart';

class ContactDetailsView extends StatefulWidget {
  const ContactDetailsView({required this.contact, super.key});

  final ContactModel contact;

  @override
  State<ContactDetailsView> createState() => _ContactDetailsViewState();
}

class _ContactDetailsViewState extends State<ContactDetailsView> {
  ContactModel get contact => widget.contact;

  @override
  void initState() {
    super.initState();
    final usersState = context.read<UsersCubit>().state;
    final alreadyResolved = usersState.maybeMap(
      loaded: (_) => true,
      orElse: () => false,
    );
    if (!alreadyResolved) {
      context.read<UsersCubit>().getAllUsers();
    }
  }

  String _avatarUrl() {
    final avatar = contact.avatar;
    if (avatar == null || avatar.isEmpty) return "";
    return avatar.startsWith('http')
        ? avatar
        : "https://snapcall.coddiv.com/$avatar";
  }

  void _showError(BuildContext context, String message) {
    context.showErrorSnackBar(message);
  }

  /// The contacts API returns [ContactModel.userId] as the *owner* of this
  /// contact-book entry (i.e. the current logged-in user), not the account
  /// id of the person the contact refers to - using it as a receiver/
  /// participant id was causing "cannot call yourself" / participant-count
  /// errors for every contact. The only reliable way to find their real
  /// SnapCalls account is to match this contact's phone number against the
  /// registered-users directory.
  static String _normalizedPhone(String raw) =>
      raw.replaceAll(RegExp(r'\D'), '');

  AllUsersModel? _findRegisteredUser(List<AllUsersModel> users) {
    final target = _normalizedPhone(contact.phone);
    if (target.length < 6) return null;

    for (final user in users) {
      final candidate = _normalizedPhone(user.phone ?? '');
      if (candidate.length < 6) continue;
      if (candidate == target) return user;

      // Tolerates leading '+' / '00' / country-code formatting differences
      // by comparing the trailing subscriber-number digits.
      if (candidate.length >= 9 &&
          target.length >= 9 &&
          candidate.substring(candidate.length - 9) ==
              target.substring(target.length - 9)) {
        return user;
      }
    }
    return null;
  }

  Future<void> _startCall(
    BuildContext context,
    int receiverId,
    String initialType,
  ) async {
    final options = await CallStartOptionsDialog.show(
      context,
      receiverName: contact.name,
      initialType: initialType,
    );
    if (options == null || !context.mounted) return;
    await context.read<CallsCubit>().startCallSession(
      receiverId: receiverId,
      receiverName: contact.name,
      receiverAvatar: contact.avatar,
      type: options.type,
      duration: options.duration,
    );
  }

  Future<void> _sendInvitation(BuildContext context) async {
    final name = contact.name.trim().isEmpty
        ? context.tr.defaultUserName
        : contact.name.trim();
    await SharePlus.instance.share(
      ShareParams(
        text: context.tr.inviteMessage(name, UiConstants.inviteDownloadUrl),
        subject: context.tr.sendInvitation,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<ChatCubit>(),
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.surface,
          elevation: 0,
          centerTitle: true,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1),
            child: Container(
              height: 1,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.cardBorder.withValues(alpha: 0),
                    AppColors.cardBorder,
                    AppColors.cardBorder.withValues(alpha: 0),
                  ],
                ),
              ),
            ),
          ),
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: AppColors.textPrimary,
              size: 18.sp,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            context.tr.contactDetailsTitle,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
              letterSpacing: 0.3,
            ),
          ),
        ),
        body: BlocListener<ChatCubit, chat_state.ChatState>(
          listener: (context, state) {
            state.maybeWhen(
              createChatSuccess: (chat) {
                context.pushNamed(chatPageRoute, arguments: {'chat': chat});
              },
              createChatError: (message) => _showError(context, message),
              orElse: () {},
            );
          },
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
                        ColoredBox(
                          color: AppColors.textPrimary.withValues(alpha: 0.15),
                          child: const Center(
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
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.cardBorder),
        boxShadow: [
          BoxShadow(
            color: AppColors.accentPurple.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 92.r,
            height: 92.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppColors.accentGradient,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryColor.withValues(alpha: 0.35),
                  blurRadius: 18,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Padding(
              padding: EdgeInsets.all(3.r),
              child: Container(
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.cardElevated,
                ),
                child: ClipOval(
                  child: avatarUrl.isEmpty
                      ? Center(
                          child: Text(
                            initial,
                            style: TextStyle(
                              fontSize: 30.sp,
                              fontWeight: FontWeight.w700,
                              color: AppColors.accentCyan,
                            ),
                          ),
                        )
                      : CachedNetworkImageWrapper(
                          imageUrl: avatarUrl,
                          height: 86.r,
                          width: 86.r,
                          fit: BoxFit.cover,
                          useAvatarPlaceholder: true,
                        ),
                ),
              ),
            ),
          ),
          SizedBox(height: 14.h),
          Text(
            contact.name,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
              letterSpacing: 0.3,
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
                color: AppColors.textMuted,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildActionsRow(BuildContext context, {required bool isBusy}) {
    return BlocBuilder<UsersCubit, users_state.UsersState>(
      builder: (context, state) {
        return state.when(
          initial: _buildResolvingCard,
          loading: _buildResolvingCard,
          error: (_) => _buildResolutionErrorCard(context),
          loaded: (users) {
            final registeredUser = _findRegisteredUser(users);
            if (registeredUser == null) {
              return _buildInviteCard(context);
            }
            return _buildCallActionsCard(
              context,
              receiverId: registeredUser.id,
              isBusy: isBusy,
            );
          },
        );
      },
    );
  }

  Widget _buildCallActionsCard(
    BuildContext context, {
    required int receiverId,
    required bool isBusy,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 8.w),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.cardBorder),
        boxShadow: [
          BoxShadow(
            color: AppColors.accentPurple.withValues(alpha: 0.08),
            blurRadius: 16,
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
                      participantIds: [receiverId],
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
                : () => _startCall(context, receiverId, 'audio'),
          ),
          _ContactAction(
            icon: Icons.videocam_rounded,
            label: context.tr.video,
            color: AppColors.infoColor,
            onTap: isBusy
                ? null
                : () => _startCall(context, receiverId, 'video'),
          ),
        ],
      ),
    );
  }

  /// Shown while the registered-users directory (used to resolve this
  /// contact's real account id) is being fetched.
  Widget _buildResolvingCard() {
    return Container(
      height: 86.h,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: SizedBox(
        width: 22.r,
        height: 22.r,
        child: const CircularProgressIndicator(
          strokeWidth: 2.5,
          color: AppColors.accentCyan,
        ),
      ),
    );
  }

  Widget _buildResolutionErrorCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 16.w),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        children: [
          Icon(
            Icons.error_outline_rounded,
            color: AppColors.textMuted,
            size: 20.sp,
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(
              context.tr.contactStatusCheckFailed,
              style: TextStyle(fontSize: 12.5.sp, color: AppColors.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () =>
                context.read<UsersCubit>().getAllUsers(isRefresh: true),
            child: Text(
              context.tr.retryLabel,
              style: const TextStyle(color: AppColors.accentCyan),
            ),
          ),
        ],
      ),
    );
  }

  /// Shown when this contact's phone number doesn't match any registered
  /// SnapCalls account - chat/call can't work until they join, so we offer
  /// an invite instead of a doomed API call.
  Widget _buildInviteCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 18.h, horizontal: 16.w),
      decoration: BoxDecoration(
        color: AppColors.warningColor.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.warningColor.withValues(alpha: 0.35)),
      ),
      child: Column(
        children: [
          Icon(
            Icons.person_add_alt_1_rounded,
            color: AppColors.warningColor,
            size: 26.sp,
          ),
          SizedBox(height: 8.h),
          Text(
            context.tr.contactNotRegisteredTitle,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 4.h),
          Text(
            context.tr.contactNotRegisteredMessage,
            style: TextStyle(fontSize: 12.sp, color: AppColors.grey.shade500),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 14.h),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _sendInvitation(context),
              icon: const Icon(Icons.ios_share_rounded, size: 18),
              label: Text(context.tr.sendInvitation),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 12.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
            ),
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
            color: AppColors.accentCyan,
            letterSpacing: 0.3,
          ),
        ),
        SizedBox(height: 10.h),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            gradient: AppColors.cardGradient,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Column(
            children: [
              _buildInfoRow(
                Icons.phone_rounded,
                context.tr.phone,
                contact.phone,
              ),
              if (hasEmail) ...[
                Divider(height: 24.h, color: AppColors.cardElevated),
                _buildInfoRow(
                  Icons.email_rounded,
                  context.tr.email,
                  contact.email!,
                ),
              ],
              if (hasNotes) ...[
                Divider(height: 24.h, color: AppColors.cardElevated),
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
        Icon(icon, size: 18.sp, color: AppColors.accentCyan),
        SizedBox(width: 10.w),
        Text(
          label,
          style: TextStyle(fontSize: 13.sp, color: AppColors.textMuted),
        ),
        const Spacer(),
        Text(
          value,
          style: TextStyle(
            fontSize: 13.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
          textAlign: TextAlign.end,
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
                color: color.withValues(alpha: isDisabled ? 0.05 : 0.15),
                shape: BoxShape.circle,
                border: Border.all(
                  color: color.withValues(alpha: isDisabled ? 0.05 : 0.3),
                  width: 0.8,
                ),
              ),
              child: Icon(
                icon,
                color: isDisabled ? AppColors.borderStrong : color,
                size: 22.sp,
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              label,
              style: TextStyle(
                fontSize: 11.5.sp,
                fontWeight: FontWeight.w600,
                color: isDisabled ? AppColors.borderStrong : AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
