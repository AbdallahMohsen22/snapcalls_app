import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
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
import 'package:intl/intl.dart';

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

  void _showAttachmentOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.primaryWhite,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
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
                  color: AppColors.grey.shade200,
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
              _AttachmentOption(
                icon: Icons.insert_drive_file_rounded,
                iconColor: AppColors.primaryColor,
                label: context.tr.attachDocument,
                onTap: () {
                  Navigator.pop(context);
                  _pickFile();
                },
              ),
              SizedBox(height: 8.h),
              _AttachmentOption(
                icon: Icons.image_rounded,
                iconColor: AppColors.accentGreen,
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
      return Scaffold(
        backgroundColor: AppColors.primaryWhite,
        body: const Center(
          child: CircularProgressIndicator(color: AppColors.primaryColor),
        ),
      );
    }

    final otherParticipant = chat.participants?.firstWhere(
      (p) => p.userId != currentUserId,
      orElse: () => chat.participants!.first,
    );
    final chatTitle = chat.name ?? otherParticipant?.user?.name ?? context.tr.chat;

    return Scaffold(
      backgroundColor: AppColors.primaryWhite,
      body: SafeArea(
        child: Column(
          children: [
            _ChatHeader(
              title: chatTitle,
              avatarUrl: _getFileUrl(otherParticipant?.user?.avatar),
              onBack: () => Navigator.pop(context),
            ),

            Expanded(
              child: Container(
                color: AppColors.grey.shade50,
                child: BlocBuilder<ChatCubit, ChatState>(
                  builder: (context, state) {
                    return state.maybeWhen(
                      getMessagesLoading: () => const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primaryColor,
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
                          return Center(
                            child: Text(
                              context.tr.noMessagesYetStartConversation,
                              style: CustomTextStyle.kTextStyleF13.copyWith(
                                color: AppColors.grey.shade400,
                              ),
                            ),
                          );
                        }
                        return ListView.builder(
                          reverse: true,
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 16.h,
                          ),
                          itemCount: messages.length,
                          itemBuilder: (context, index) {
                            final MessageModel message = messages[index];
                            final isMe = message.senderId == currentUserId;

                            return isMe
                                ? _buildMyMessage(
                                    context,
                                    message.message,
                                    _formatTime(message.createdAt),
                                    type: message.type,
                                    filePath: message.filePath,
                                  )
                                : _buildOpponentMessage(
                                    context,
                                    message.sender?.name ?? context.tr.defaultUserName,
                                    message.message,
                                    _formatTime(message.createdAt),
                                    message.sender?.avatar,
                                    type: message.type,
                                    filePath: message.filePath,
                                  );
                          },
                        );
                      },
                      orElse: () => const SizedBox.shrink(),
                    );
                  },
                ),
              ),
            ),

            _buildInputArea(),
          ],
        ),
      ),
    );
  }

  Widget _buildInputArea() {
    //final hasText = _messageController.text.trim().isNotEmpty;
    const hasText = true;
    return Container(
      padding: EdgeInsets.fromLTRB(12.w, 10.h, 12.w, 10.h),
      decoration: BoxDecoration(
        color: AppColors.primaryWhite,
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Tooltip(
              message: context.tr.attachFile,
              child: _InputIconButton(
                icon: Icons.add_rounded,
                background: AppColors.primaryColor.withValues(alpha: 0.1),
                iconColor: AppColors.primaryColor,
                onTap: _showAttachmentOptions,
              ),
            ),
            SizedBox(width: 6.w),
            Expanded(
              child: Container(
                padding: EdgeInsetsDirectional.only(start: 6.w, end: 6.w),
                decoration: BoxDecoration(
                  color: AppColors.grey.shade50,
                  borderRadius: BorderRadius.circular(26.r),
                  //border: Border.all(color: AppColors.grey.shade200),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _messageController,
                        textAlign: TextAlign.right,
                        minLines: 1,
                        maxLines: 5,
                        textCapitalization: TextCapitalization.sentences,
                        style: CustomTextStyle.k400RegularF14,
                        onSubmitted: (_) => _sendTextMessage(),
                        decoration: InputDecoration(
                          hintText: context.tr.typeAMessage,
                          hintStyle: CustomTextStyle.kFormFieldTextStyle,
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(
                            vertical: 12.h,
                            horizontal: 6.w,
                          ),
                        ),
                      ),
                    ),
                    /*Tooltip(
                      message: context.tr.emojis,
                      child: _InputIconButton(
                        icon: Icons.emoji_emotions_outlined,
                        iconColor: AppColors.grey.shade400,
                        onTap: () {},
                      ),
                    ),*/
                    Tooltip(
                      message: context.tr.takePhoto,
                      child: _InputIconButton(
                        icon: Icons.camera_alt_rounded,
                        iconColor: AppColors.grey.shade400,
                        onTap: () => _pickImage(ImageSource.camera),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: 8.w),
            Tooltip(
              message: hasText ? context.tr.send : context.tr.recordVoice,
              child: InkWell(
                onTap: hasText
                    ? _sendTextMessage
                    : () {
                        // TODO: Implement voice recording
                      },
                borderRadius: BorderRadius.circular(24.r),
                child: Container(
                  width: 46.w,
                  height: 46.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: hasText
                        ? AppColors.primaryColor
                        : AppColors.grey.shade100,
                    shape: BoxShape.circle,
                    boxShadow: hasText
                        ? [
                            BoxShadow(
                              color: AppColors.primaryColor.withValues(
                                alpha: 0.3,
                              ),
                              blurRadius: 10,
                              offset: const Offset(0, 3),
                            ),
                          ]
                        : null,
                  ),
                  child: Icon(
                    hasText ? Icons.send_rounded : Icons.mic_none_rounded,
                    color: hasText
                        ? AppColors.primaryWhite
                        : AppColors.grey.shade500,
                    size: 22.sp,
                  ),
                ),
              ),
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
              color: AppColors.primaryColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(18.r),
                topRight: Radius.circular(18.r),
                bottomLeft: Radius.circular(18.r),
                bottomRight: Radius.circular(4.r),
              ),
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
                      textAlign: TextAlign.right,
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
                      Icons.done_rounded,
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
  }) {
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: Padding(
        padding: EdgeInsets.only(bottom: 12.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            _Avatar(url: _getFileUrl(avatarUrl), name: name, size: 32.r),
            SizedBox(width: 8.w),
            Flexible(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 0.68.sw),
                child: Container(
                  padding: EdgeInsets.all(12.r),
                  decoration: BoxDecoration(
                    color: AppColors.primaryWhite,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(18.r),
                      topRight: Radius.circular(18.r),
                      bottomLeft: Radius.circular(4.r),
                      bottomRight: Radius.circular(18.r),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.black.withValues(alpha: 0.05),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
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
                              color: AppColors.primaryColor,
                            ),
                          ),
                        ),
                      if (type == 'image' && filePath != null)
                        _MessageImage(url: _getFileUrl(filePath)),
                      if (type == 'file' && filePath != null)
                        _MessageFileChip(
                          fileName: filePath.split('/').last,
                          foreground: AppColors.primaryColor,
                          background: AppColors.primaryColor.withValues(
                            alpha: 0.08,
                          ),
                        ),
                      if (message.isNotEmpty)
                        Padding(
                          padding: EdgeInsets.only(
                            top: (type == 'image' || type == 'file') ? 8.h : 0,
                          ),
                          child: Text(
                            message,
                            textAlign: TextAlign.right,
                            style: CustomTextStyle.kTextStyleF14.copyWith(
                              color: AppColors.black,
                              height: 1.4,
                            ),
                          ),
                        ),
                      SizedBox(height: 6.h),
                      Text(
                        time,
                        style: CustomTextStyle.kTextStyleF10.copyWith(
                          color: AppColors.grey.shade400,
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

class _ChatHeader extends StatelessWidget {
  const _ChatHeader({
    required this.title,
    required this.avatarUrl,
    required this.onBack,
  });

  final String title;
  final String avatarUrl;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: AppColors.primaryWhite,
        border: Border(bottom: BorderSide(color: AppColors.grey.shade100)),
      ),
      child: Row(
        children: [
          Tooltip(
            message: context.tr.back,
            child: InkWell(
              onTap: onBack,
              borderRadius: BorderRadius.circular(12.r),
              child: Container(
                padding: EdgeInsets.all(8.r),
                decoration: BoxDecoration(
                  color: AppColors.primaryColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  size: 16.sp,
                  color: AppColors.primaryColor,
                ),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          _Avatar(url: avatarUrl, name: title, size: 40.r),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: CustomTextStyle.kTextStyleF15.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.black,
              ),
            ),
          ),
        ],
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
      backgroundColor: AppColors.primaryColor.withValues(alpha: 0.12),
      child: Text(
        initial,
        style: CustomTextStyle.kTextStyleF14.copyWith(
          color: AppColors.primaryColor,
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
        barrierColor: AppColors.black,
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
              color: AppColors.grey.shade100,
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
              color: AppColors.grey.shade100,
              height: 150.h,
              width: 200.w,
              alignment: Alignment.center,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.broken_image_rounded,
                    size: 32.r,
                    color: AppColors.grey.shade400,
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    context.tr.couldNotLoadImage,
                    style: CustomTextStyle.kTextStyleF10.copyWith(
                      color: AppColors.grey.shade400,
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
      backgroundColor: AppColors.black,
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
                      color: AppColors.grey.shade400,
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
                    color: AppColors.black.withValues(alpha: 0.4),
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
    this.background,
  });

  final IconData icon;
  final VoidCallback onTap;
  final Color? iconColor;
  final Color? background;

  @override
  Widget build(BuildContext context) {
    final content = Padding(
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 10.h),
      child: Icon(
        icon,
        color: iconColor ?? AppColors.grey.shade400,
        size: 22.sp,
      ),
    );

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.r),
      child: background == null
          ? content
          : Container(
              decoration: BoxDecoration(
                color: background,
                shape: BoxShape.circle,
              ),
              child: content,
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
                color: AppColors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
