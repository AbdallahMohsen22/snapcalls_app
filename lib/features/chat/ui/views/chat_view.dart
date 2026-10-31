import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:snapcalls_app/cubits/blocked_users_cubit/blocked_users_cubit.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/call_start_options_dialog.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/snap_calls_brand_header.dart';
import 'package:snapcalls_app/features/safety/data/models/blocked_user_model.dart';
import 'package:snapcalls_app/features/safety/ui/safety_actions.dart';
import 'package:snapcalls_app/features/scheduled/ui/views/schedule_call_view.dart';
import 'package:snapcalls_app/features/auth/data/repositories/auth_repository.dart';

import 'package:snapcalls_app/cubits/chat_cubit/chat_cubit.dart';
import 'package:snapcalls_app/cubits/chat_cubit/chat_state.dart';
import 'package:snapcalls_app/features/chat/data/models/chat_model.dart';
import 'package:snapcalls_app/features/chat/data/models/message_model.dart';
import 'package:snapcalls_app/features/auth/data/models/user_model.dart'
    as auth;
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart' show DateFormat;

class ChatView extends StatefulWidget {
  const ChatView({super.key});

  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> {
  final TextEditingController _messageController = TextEditingController();
  late ChatModel chat;
  auth.UserModel? currentUser;
  int? currentUserId;

  bool _isMessagesFetched = false;

  @override
  void initState() {
    super.initState();
    _loadCurrentUser();
    _messageController.addListener(() {
      setState(() {});
    });
  }

  Future<void> _loadCurrentUser() async {
    final user = await di<AuthRepository>().getUserData();
    setState(() {
      currentUser = user;
      currentUserId = user?.id;
    });
  }

  Future<void> _pickImage(ImageSource source) async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: source);

    if (image != null && mounted) {
      await context.read<ChatCubit>().sendFileMessage(
        chatId: chat.id,
        file: File(image.path),
        type: 'image',
      );
    }
  }

  Future<void> _pickFile() async {
    final FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null && result.files.single.path != null && mounted) {
      await context.read<ChatCubit>().sendFileMessage(
        chatId: chat.id,
        file: File(result.files.single.path!),
        type: 'file',
      );
    }
  }

  Future<void> _sendTextMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;
    _messageController.clear();
    await context.read<ChatCubit>().sendMessage(chat.id, text);
  }

  /// Group chats carry a name; 1:1 chats don't.
  bool get _isGroupChat => chat.name != null;

  /// The other person in a 1:1 chat (null in group chats).
  ParticipantModel? get _otherParticipant {
    if (_isGroupChat) return null;
    final participants = chat.participants ?? const [];
    for (final p in participants) {
      if (p.userId != currentUserId) return p;
    }
    return null;
  }

  Future<void> _startCall() async {
    final other = _otherParticipant;
    if (other == null) return;
    final name = other.user?.name ?? context.tr.defaultUserName;
    final options = await CallStartOptionsDialog.show(
      context,
      receiverName: name,
    );
    if (options == null || !mounted) return;
    await context.read<CallsCubit>().startCallSession(
      receiverId: other.userId,
      receiverName: other.user?.name,
      receiverAvatar: other.user?.avatar,
      type: options.type,
      duration: options.duration,
      reason: options.reason,
    );
  }

  Future<void> _scheduleCall() async {
    final other = _otherParticipant;
    if (other == null) return;
    final scheduled = await ScheduleCallView.open(
      context,
      receiverId: other.userId,
      receiverName: other.user?.name,
      receiverAvatarUrl: _getFileUrl(other.user?.avatar),
    );
    if (scheduled && mounted) {
      await context.read<ScheduledCubit>().getScheduledCalls(isRefresh: true);
    }
  }

  Future<void> _sendQuickReply(String text) async {
    await context.read<ChatCubit>().sendMessage(chat.id, text);
  }

  static DateTime? _parseDay(String? createdAt) {
    final time = createdAt == null ? null : DateTime.tryParse(createdAt);
    if (time == null) return null;
    final local = time.toLocal();
    return DateTime(local.year, local.month, local.day);
  }

  String _dayLabel(DateTime day) {
    final now = DateTime.now();
    final diff = DateTime(now.year, now.month, now.day).difference(day).inDays;
    if (diff == 0) return context.tr.dateToday;
    if (diff == 1) return context.tr.dateYesterday;
    return DateFormat.yMMMd(
      Localizations.localeOf(context).toString(),
    ).format(day);
  }

  void _showAttachmentOptions() {
    showModalBottomSheet(
      context: context,
      showDragHandle: false,
      backgroundColor: AppColors.surface,
      builder: (context) => SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(20.r, 12.r, 20.r, 24.r),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40.w,
                height: 4.h,
                margin: EdgeInsets.only(bottom: 16.h),
                decoration: BoxDecoration(
                  color: AppColors.borderStrong,
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
              _AttachmentOption(
                icon: Icons.insert_drive_file_rounded,
                iconColor: AppColors.accentCyan,
                label: context.tr.attachDocument,
                onTap: () {
                  Navigator.pop(context);
                  _pickFile();
                },
              ),
              SizedBox(height: 8.h),
              _AttachmentOption(
                icon: Icons.image_rounded,
                iconColor: AppColors.accentPurple,
                label: context.tr.photoGallery,
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    if (args != null && args.containsKey('chat')) {
      chat = args['chat'];
      if (!_isMessagesFetched) {
        context.read<ChatCubit>().getChatMessages(chat.id, refresh: true);
        _isMessagesFetched = true;
      }
    }
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (currentUserId == null) {
      return const Scaffold(
        body: GlowBackground(
          child: Center(
            child: CircularProgressIndicator(color: AppColors.accentCyan),
          ),
        ),
      );
    }

    final other = _otherParticipant;
    final firstOther = chat.participants
        ?.where((p) => p.userId != currentUserId)
        .firstOrNull;
    final chatTitle = chat.name ?? firstOther?.user?.name ?? context.tr.chat;
    final otherUser = other == null
        ? null
        : BlockedUserModel(
            id: other.userId,
            name: other.user?.name,
            avatar: other.user?.avatar,
          );
    final isBlocked = context.select<BlockedUsersCubit, bool>(
      (cubit) => cubit.state.isBlocked(other?.userId),
    );
    final showScheduleShortcut = other != null && !isBlocked;

    return Scaffold(
      body: GlowBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              SizedBox(height: 6.h),
              const SnapCallsBrandHeader(),
              SizedBox(height: 10.h),
              _ChatHeader(
                title: chatTitle,
                avatarUrl: _getFileUrl(firstOther?.user?.avatar),
                onBack: () => Navigator.pop(context),
                onCall: other == null || isBlocked ? null : _startCall,
                menu: otherUser == null
                    ? null
                    : SafetyMenuButton(user: otherUser),
              ),
              Expanded(
                child: BlocBuilder<ChatCubit, ChatState>(
                  builder: (context, state) {
                    return state.maybeWhen(
                      getMessagesLoading: () => const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.accentCyan,
                        ),
                      ),
                      getMessagesError: (message) => Center(
                        child: Text(
                          message,
                          style: CustomTextStyle.kTextStyleF14.copyWith(
                            color: AppColors.errorColor,
                          ),
                        ),
                      ),
                      getMessagesSuccess: (messages, hasReachedMax) {
                        if (messages.isEmpty) {
                          return LayoutBuilder(
                            builder: (context, constraints) =>
                                SingleChildScrollView(
                                  child: ConstrainedBox(
                                    constraints: BoxConstraints(
                                      minHeight: constraints.hasBoundedHeight
                                          ? constraints.maxHeight
                                          : 0,
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        EmptyStateView(
                                          icon: Icons.waving_hand_rounded,
                                          title: context.tr.emptyChatTitle,
                                          message: context.tr.emptyChatMessage,
                                        ),
                                        if (showScheduleShortcut)
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 16.w,
                                            ),
                                            child: _ScheduleShortcut(
                                              onTap: _scheduleCall,
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                ),
                          );
                        }
                        // The list is reversed (newest at the bottom), so the
                        // optional schedule shortcut is index 0.
                        final offset = showScheduleShortcut ? 1 : 0;
                        return ListView.builder(
                          reverse: true,
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 12.h,
                          ),
                          itemCount: messages.length + offset,
                          itemBuilder: (context, index) {
                            if (index < offset) {
                              return Padding(
                                padding: EdgeInsets.only(top: 4.h, bottom: 8.h),
                                child: Center(
                                  child: _ScheduleShortcut(
                                    onTap: _scheduleCall,
                                  ),
                                ),
                              );
                            }
                            final i = index - offset;
                            final MessageModel message = messages[i];
                            final isMe = message.senderId == currentUserId;

                            // Day separator above the oldest message of each
                            // day (the next item in a reversed list is older).
                            final day = _parseDay(message.createdAt);
                            final olderDay = i + 1 < messages.length
                                ? _parseDay(messages[i + 1].createdAt)
                                : null;
                            final showDay =
                                day != null &&
                                (i == messages.length - 1 || day != olderDay);

                            final bubble = isMe
                                ? _buildMyMessage(
                                    context,
                                    message.message,
                                    _formatTime(message.createdAt),
                                    type: message.type,
                                    filePath: message.filePath,
                                  )
                                : _buildOpponentMessage(
                                    context,
                                    message.sender?.name ??
                                        context.tr.defaultUserName,
                                    message.message,
                                    _formatTime(message.createdAt),
                                    message.sender?.avatar,
                                    type: message.type,
                                    filePath: message.filePath,
                                    onReport: () => ReportSheet.show(
                                      context,
                                      user: BlockedUserModel(
                                        id: message.senderId,
                                        name: message.sender?.name,
                                        avatar: message.sender?.avatar,
                                      ),
                                      messageId: message.id,
                                      chatId: chat.id,
                                    ),
                                  );
                            if (!showDay) return bubble;
                            return Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _DaySeparator(label: _dayLabel(day)),
                                bubble,
                              ],
                            );
                          },
                        );
                      },
                      orElse: () => const SizedBox.shrink(),
                    );
                  },
                ),
              ),
              // Blocked: no new messages; offer Unblock instead.
              if (isBlocked && otherUser != null)
                _BlockedChatNotice(
                  onUnblock: () => unblockUser(
                    context,
                    userId: otherUser.id,
                    name: otherUser.name,
                  ),
                )
              else
                _buildInputArea(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputArea() {
    final canSend = _messageController.text.trim().isNotEmpty;
    final quickReplies = [
      context.tr.chatQuickReplyBusy,
      context.tr.chatQuickReplyCallSoon,
      context.tr.chatQuickReplySchedule,
    ];
    return Container(
      padding: EdgeInsets.fromLTRB(12.w, 10.h, 12.w, 10.h),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.95),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        border: const Border(top: BorderSide(color: AppColors.cardBorder)),
        boxShadow: [
          BoxShadow(
            color: AppColors.backgroundDeep.withValues(alpha: 0.6),
            blurRadius: 20,
            offset: const Offset(0, -6),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Quick replies: hidden while typing to leave room for the
            // keyboard and the draft.
            AnimatedSize(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              alignment: Alignment.bottomCenter,
              child: canSend
                  ? const SizedBox(width: double.infinity)
                  : Padding(
                      padding: EdgeInsets.only(bottom: 10.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Padding(
                            padding: EdgeInsetsDirectional.only(
                              start: 4.w,
                              bottom: 8.h,
                            ),
                            child: Text(
                              context.tr.chatQuickReplies,
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: AppColors.textMuted,
                              ),
                            ),
                          ),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                for (final reply in quickReplies)
                                  Padding(
                                    padding: EdgeInsetsDirectional.only(
                                      end: 8.w,
                                    ),
                                    child: _QuickReplyChip(
                                      label: reply,
                                      onTap: () => _sendQuickReply(reply),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    constraints: BoxConstraints(minHeight: 50.r),
                    padding: EdgeInsetsDirectional.only(start: 4.w, end: 4.w),
                    decoration: BoxDecoration(
                      color: AppColors.background.withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(25.r),
                      border: Border.all(
                        color: canSend
                            ? AppColors.accentCyan.withValues(alpha: 0.6)
                            : AppColors.cardBorder,
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Tooltip(
                          message: context.tr.attachFile,
                          child: _InputIconButton(
                            icon: Icons.add_circle_outline_rounded,
                            iconColor: AppColors.accentCyan,
                            onTap: _showAttachmentOptions,
                          ),
                        ),
                        Expanded(
                          child: TextField(
                            controller: _messageController,
                            textAlign: TextAlign.start,
                            minLines: 1,
                            maxLines: 5,
                            textCapitalization: TextCapitalization.sentences,
                            cursorColor: AppColors.accentCyan,
                            style: CustomTextStyle.k400RegularF14,
                            onSubmitted: (_) => _sendTextMessage(),
                            decoration: InputDecoration(
                              hintText: context.tr.typeAMessage,
                              hintStyle: CustomTextStyle.kFormFieldTextStyle,
                              filled: false,
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(
                                vertical: 15.h,
                                horizontal: 4.w,
                              ),
                            ),
                          ),
                        ),
                        Tooltip(
                          message: context.tr.takePhoto,
                          child: _InputIconButton(
                            icon: Icons.camera_alt_rounded,
                            iconColor: const Color(0xFF9B8CFF),
                            onTap: () => _pickImage(ImageSource.camera),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                Tooltip(
                  message: context.tr.send,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 50.r,
                    height: 50.r,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: canSend ? AppColors.accentGradient : null,
                      color: canSend ? null : AppColors.cardElevated,
                      border: canSend
                          ? null
                          : Border.all(color: AppColors.cardBorder),
                      boxShadow: canSend
                          ? [
                              BoxShadow(
                                color: AppColors.accentPurple.withValues(
                                  alpha: 0.45,
                                ),
                                blurRadius: 16,
                                offset: const Offset(0, 4),
                              ),
                            ]
                          : null,
                    ),
                    child: Material(
                      type: MaterialType.transparency,
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: canSend ? _sendTextMessage : null,
                        child: Icon(
                          Icons.send_rounded,
                          color: canSend
                              ? AppColors.textPrimary
                              : AppColors.textMuted,
                          size: 22.sp,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _getFileUrl(String? filePath) {
    if (filePath == null || filePath.isEmpty) return "";
    if (filePath.startsWith('http')) return filePath;

    String sanitizedPath = filePath;
    // Standard Laravel storage link mapping
    if (sanitizedPath.startsWith('storage/app/public/')) {
      sanitizedPath = sanitizedPath.replaceFirst(
        'storage/app/public/',
        'storage/',
      );
    } else if (sanitizedPath.startsWith('public/')) {
      // Sometimes paths might start with public/ which is usually root
      sanitizedPath = sanitizedPath.replaceFirst('public/', '');
    }

    if (sanitizedPath.startsWith('/')) {
      sanitizedPath = sanitizedPath.substring(1);
    }

    return "https://snapcall.coddiv.com/$sanitizedPath";
  }

  String _formatTime(String? createdAt) {
    if (createdAt == null) return "";
    try {
      final dateTime = DateTime.parse(createdAt);
      return DateFormat('h:mm a').format(dateTime);
    } catch (e) {
      return "";
    }
  }

  Widget _buildMyMessage(
    BuildContext context,
    String message,
    String time, {
    String? type,
    String? filePath,
  }) {
    return Align(
      alignment: AlignmentDirectional.centerEnd,
      child: Padding(
        padding: EdgeInsets.only(bottom: 12.h),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 0.75.sw),
          child: Container(
            padding: EdgeInsets.all(12.r),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: AlignmentDirectional.topStart,
                end: AlignmentDirectional.bottomEnd,
                colors: [AppColors.accentCyan, AppColors.primaryColor],
              ),
              borderRadius: BorderRadiusDirectional.only(
                topStart: Radius.circular(18.r),
                topEnd: Radius.circular(18.r),
                bottomStart: Radius.circular(18.r),
                bottomEnd: Radius.circular(4.r),
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.accentCyan.withValues(alpha: 0.28),
                  blurRadius: 14,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (type == 'image' && filePath != null)
                  _MessageImage(url: _getFileUrl(filePath)),
                if (type == 'file' && filePath != null)
                  _MessageFileChip(
                    fileName: filePath.split('/').last,
                    foreground: AppColors.primaryWhite,
                    background: AppColors.primaryWhite.withValues(alpha: 0.16),
                  ),
                if (message.isNotEmpty)
                  Padding(
                    padding: EdgeInsets.only(
                      top: (type == 'image' || type == 'file') ? 8.h : 0,
                    ),
                    child: Text(
                      message,
                      style: CustomTextStyle.kTextStyleF14.copyWith(
                        color: AppColors.primaryWhite,
                        height: 1.4,
                      ),
                    ),
                  ),
                SizedBox(height: 6.h),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      time,
                      style: CustomTextStyle.kTextStyleF10.copyWith(
                        color: AppColors.primaryWhite.withValues(alpha: 0.8),
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Icon(
                      Icons.done_all_rounded,
                      size: 14.sp,
                      color: AppColors.primaryWhite.withValues(alpha: 0.8),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOpponentMessage(
    BuildContext context,
    String name,
    String message,
    String time,
    String? avatarUrl, {
    String? type,
    String? filePath,
    VoidCallback? onReport,
  }) {
    final bubble = _buildOpponentBubble(
      context,
      name,
      message,
      time,
      avatarUrl,
      type: type,
      filePath: filePath,
    );
    if (onReport == null) return bubble;
    // Long-press a received message to report it (Guideline 1.2).
    return GestureDetector(
      onLongPress: () => _showMessageActions(onReport),
      child: bubble,
    );
  }

  void _showMessageActions(VoidCallback onReport) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: AppColors.surface,
      builder: (sheetContext) => SafeArea(
        child: ListTile(
          leading: const Icon(Icons.flag_outlined, color: AppColors.reject),
          title: Text(
            sheetContext.tr.reportMessage,
            style: const TextStyle(color: AppColors.reject),
          ),
          onTap: () {
            Navigator.pop(sheetContext);
            onReport();
          },
        ),
      ),
    );
  }

  Widget _buildOpponentBubble(
    BuildContext context,
    String name,
    String message,
    String time,
    String? avatarUrl, {
    String? type,
    String? filePath,
  }) {
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: Padding(
        padding: EdgeInsets.only(bottom: 12.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            // In a 1:1 chat the header already shows who this is.
            if (_isGroupChat) ...[
              Container(
                padding: EdgeInsets.all(1.5.r),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppColors.accentGradient,
                ),
                child: _Avatar(
                  url: _getFileUrl(avatarUrl),
                  name: name,
                  size: 30.r,
                ),
              ),
              SizedBox(width: 8.w),
            ],
            Flexible(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 0.68.sw),
                child: Container(
                  padding: EdgeInsets.all(12.r),
                  decoration: BoxDecoration(
                    gradient: AppColors.cardGradient,
                    border: Border.all(
                      color: AppColors.accentPurple.withValues(alpha: 0.35),
                    ),
                    borderRadius: BorderRadiusDirectional.only(
                      topStart: Radius.circular(18.r),
                      topEnd: Radius.circular(18.r),
                      bottomStart: Radius.circular(4.r),
                      bottomEnd: Radius.circular(18.r),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.backgroundDeep.withValues(alpha: 0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if ((chat.name != null))
                        Padding(
                          padding: EdgeInsets.only(bottom: 4.h),
                          child: Text(
                            name,
                            style: CustomTextStyle.kTextStyleF12.copyWith(
                              fontWeight: FontWeight.w700,
                              color: AppColors.accentCyan,
                            ),
                          ),
                        ),
                      if (type == 'image' && filePath != null)
                        _MessageImage(url: _getFileUrl(filePath)),
                      if (type == 'file' && filePath != null)
                        _MessageFileChip(
                          fileName: filePath.split('/').last,
                          foreground: AppColors.accentCyan,
                          background: AppColors.accentCyan.withValues(
                            alpha: 0.12,
                          ),
                        ),
                      if (message.isNotEmpty)
                        Padding(
                          padding: EdgeInsets.only(
                            top: (type == 'image' || type == 'file') ? 8.h : 0,
                          ),
                          child: Text(
                            message,
                            style: CustomTextStyle.kTextStyleF14.copyWith(
                              color: AppColors.textPrimary,
                              height: 1.4,
                            ),
                          ),
                        ),
                      SizedBox(height: 6.h),
                      Text(
                        time,
                        style: CustomTextStyle.kTextStyleF10.copyWith(
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Glass header card: back, ringed avatar, name and (1:1 only) a call button.
class _ChatHeader extends StatelessWidget {
  const _ChatHeader({
    required this.title,
    required this.avatarUrl,
    required this.onBack,
    this.onCall,
    this.menu,
  });

  final String title;
  final String avatarUrl;
  final VoidCallback onBack;

  /// Null hides the call button (e.g. group chats).
  final VoidCallback? onCall;

  /// Report / Block menu (1:1 chats only).
  final Widget? menu;

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: GlassCard(
        radius: 20,
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.h),
        child: Row(
          children: [
            IconButton(
              tooltip: context.tr.back,
              onPressed: onBack,
              icon: Icon(
                isRtl
                    ? Icons.chevron_right_rounded
                    : Icons.chevron_left_rounded,
                color: AppColors.textPrimary,
                size: 28.sp,
              ),
            ),
            // Gradient ring + glow around the avatar, as on the call screens.
            Container(
              padding: EdgeInsets.all(2.r),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: AppColors.accentGradient,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.accentCyan.withValues(alpha: 0.35),
                    blurRadius: 12,
                  ),
                ],
              ),
              child: Container(
                padding: EdgeInsets.all(2.r),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.background,
                ),
                child: _Avatar(url: avatarUrl, name: title, size: 44.r),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: CustomTextStyle.kTextStyleF17.copyWith(
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            if (onCall != null)
              GlassIconButton(
                icon: Icons.call_rounded,
                color: AppColors.accentCyan,
                tooltip: context.tr.call,
                onTap: onCall!,
              ),
            if (menu != null) menu!,
          ],
        ),
      ),
    );
  }
}

/// "Today" / "Yesterday" / date pill between hairlines.
class _DaySeparator extends StatelessWidget {
  const _DaySeparator({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final line = Expanded(
      child: Container(height: 1, color: AppColors.cardBorder),
    );
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      child: Row(
        children: [
          line,
          Container(
            margin: EdgeInsets.symmetric(horizontal: 10.w),
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 5.h),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(14.r),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          line,
        ],
      ),
    );
  }
}

/// Outlined "Schedule call" pill shown under the latest message (1:1 only).
class _ScheduleShortcut extends StatelessWidget {
  const _ScheduleShortcut({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(18.r);
    return Material(
      color: AppColors.background.withValues(alpha: 0.8),
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(
          color: AppColors.accentCyan.withValues(alpha: 0.7),
          width: 1.4,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        customBorder: RoundedRectangleBorder(borderRadius: radius),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 12.h),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.calendar_month_rounded,
                size: 20.sp,
                color: AppColors.textPrimary,
              ),
              SizedBox(width: 10.w),
              Text(
                context.tr.scheduleCall,
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Outlined pill that sends a canned reply.
class _QuickReplyChip extends StatelessWidget {
  const _QuickReplyChip({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(16.r);
    return Material(
      color: AppColors.background.withValues(alpha: 0.7),
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(color: AppColors.accentPurple.withValues(alpha: 0.5)),
      ),
      child: InkWell(
        onTap: onTap,
        customBorder: RoundedRectangleBorder(borderRadius: radius),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 9.h),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.url, required this.name, required this.size});

  final String url;
  final String name;
  final double size;

  Widget _placeholder() {
    final initial = name.trim().isNotEmpty ? name.trim()[0].toUpperCase() : "?";
    return CircleAvatar(
      radius: size / 2,
      backgroundColor: AppColors.cardElevated,
      child: Text(
        initial,
        style: CustomTextStyle.kTextStyleF14.copyWith(
          color: AppColors.accentCyan,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (url.isEmpty) return _placeholder();

    return ClipOval(
      child: CachedNetworkImage(
        imageUrl: url,
        width: size,
        height: size,
        fit: BoxFit.cover,
        fadeInDuration: const Duration(milliseconds: 150),
        placeholder: (context, url) => _placeholder(),
        errorWidget: (context, url, error) => _placeholder(),
      ),
    );
  }
}

class _MessageImage extends StatelessWidget {
  const _MessageImage({required this.url});

  final String url;

  void _openPreview(BuildContext context) {
    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        barrierColor: AppColors.textPrimary,
        pageBuilder: (context, animation, secondaryAnimation) => FadeTransition(
          opacity: animation,
          child: _ImagePreviewScreen(url: url),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _openPreview(context),
      child: Hero(
        tag: url,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14.r),
          child: CachedNetworkImage(
            imageUrl: url,
            fit: BoxFit.cover,
            height: 150.h,
            width: 200.w,
            fadeInDuration: const Duration(milliseconds: 150),
            progressIndicatorBuilder: (context, url, progress) => Container(
              color: AppColors.cardElevated,
              height: 150.h,
              width: 200.w,
              alignment: Alignment.center,
              child: CircularProgressIndicator(
                color: AppColors.primaryColor,
                strokeWidth: 2,
                value: progress.progress,
              ),
            ),
            errorWidget: (context, url, error) => Container(
              color: AppColors.cardElevated,
              height: 150.h,
              width: 200.w,
              alignment: Alignment.center,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.broken_image_rounded,
                    size: 32.r,
                    color: AppColors.textMuted,
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    context.tr.couldNotLoadImage,
                    style: CustomTextStyle.kTextStyleF10.copyWith(
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ImagePreviewScreen extends StatelessWidget {
  const _ImagePreviewScreen({required this.url});

  final String url;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.textPrimary,
      body: Stack(
        children: [
          Positioned.fill(
            child: InteractiveViewer(
              maxScale: 4,
              child: Center(
                child: Hero(
                  tag: url,
                  child: CachedNetworkImage(
                    imageUrl: url,
                    fit: BoxFit.contain,
                    progressIndicatorBuilder: (context, url, progress) =>
                        Center(
                          child: CircularProgressIndicator(
                            color: AppColors.primaryWhite,
                            strokeWidth: 2,
                            value: progress.progress,
                          ),
                        ),
                    errorWidget: (context, url, error) => Icon(
                      Icons.broken_image_rounded,
                      size: 48.r,
                      color: AppColors.textMuted,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: 8.h,
            right: 8.w,
            child: SafeArea(
              child: InkWell(
                onTap: () => Navigator.pop(context),
                borderRadius: BorderRadius.circular(24.r),
                child: Container(
                  padding: EdgeInsets.all(10.r),
                  decoration: BoxDecoration(
                    color: AppColors.textPrimary.withValues(alpha: 0.4),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.close_rounded,
                    color: AppColors.primaryWhite,
                    size: 22.sp,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MessageFileChip extends StatelessWidget {
  const _MessageFileChip({
    required this.fileName,
    required this.foreground,
    required this.background,
  });

  final String fileName;
  final Color foreground;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.insert_drive_file_rounded, color: foreground, size: 20.sp),
          SizedBox(width: 8.w),
          Flexible(
            child: Text(
              fileName,
              style: CustomTextStyle.kTextStyleF12.copyWith(
                color: foreground,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _InputIconButton extends StatelessWidget {
  const _InputIconButton({
    required this.icon,
    required this.onTap,
    this.iconColor,
  });

  final IconData icon;
  final VoidCallback onTap;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.r),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 10.h),
        child: Icon(icon, color: iconColor ?? AppColors.textMuted, size: 22.sp),
      ),
    );
  }
}

class _AttachmentOption extends StatelessWidget {
  const _AttachmentOption({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14.r),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 4.w),
        child: Row(
          children: [
            Container(
              width: 44.w,
              height: 44.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(14.r),
              ),
              child: Icon(icon, color: iconColor, size: 24.sp),
            ),
            SizedBox(width: 14.w),
            Text(
              label,
              style: CustomTextStyle.kTextStyleF15.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Replaces the message input when the other person is blocked.
class _BlockedChatNotice extends StatelessWidget {
  const _BlockedChatNotice({required this.onUnblock});

  final VoidCallback onUnblock;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 12.h),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.95),
        border: const Border(top: BorderSide(color: AppColors.cardBorder)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            const Icon(Icons.block_rounded, color: AppColors.reject),
            SizedBox(width: 10.w),
            Expanded(
              child: Text(
                context.tr.youBlockedThisUser,
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 13.sp,
                ),
              ),
            ),
            TextButton(
              onPressed: onUnblock,
              child: Text(context.tr.unblockUser),
            ),
          ],
        ),
      ),
    );
  }
}
