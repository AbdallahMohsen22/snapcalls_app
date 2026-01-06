import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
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
import 'package:snapcalls_app/core/constants/api_constants.dart';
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

  void _showAttachmentOptions() {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) => Container(
        padding: EdgeInsets.all(20.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(
                Icons.insert_drive_file,
                color: Colors.blue,
                size: 28.sp,
              ),
              title: Text("مستند", style: TextStyle(fontSize: 16.sp)),
              onTap: () {
                Navigator.pop(context);
                _pickFile();
              },
            ),
            ListTile(
              leading: Icon(Icons.image, color: Colors.green, size: 28.sp),
              title: Text("معرض الصور", style: TextStyle(fontSize: 16.sp)),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.gallery);
              },
            ),
          ],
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
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final otherParticipant = chat.participants?.firstWhere(
      (p) => p.userId != currentUserId,
      orElse: () => chat.participants!.first,
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: EdgeInsets.all(8.r),
                      decoration: BoxDecoration(
                        color: const Color(0xFFC4C4C4),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Icon(
                        Icons.arrow_back_ios_new,
                        size: 18.sp,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    chat.name ?? otherParticipant?.user?.name ?? "محادثة",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8.r),
                    child: (otherParticipant?.user?.avatar != null)
                        ? Image.network(
                            "https://snapcall.coddiv.com/${otherParticipant!.user!.avatar!}",
                            width: 38.w,
                            height: 38.h,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                Icon(Icons.person, size: 38.w),
                          )
                        : Icon(Icons.person, size: 38.w),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Container(
                color: const Color(0xFFF9F9F9),
                child: BlocBuilder<ChatCubit, ChatState>(
                  builder: (context, state) {
                    return state.maybeWhen(
                      getMessagesLoading: () =>
                          const Center(child: CircularProgressIndicator()),
                      getMessagesError: (message) =>
                          Center(child: Text(message)),
                      getMessagesSuccess: (messages, hasReachedMax) {
                        return ListView.builder(
                          reverse: true,
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 20.h,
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
                                    currentUser?.avatar ?? "",
                                    type: message.type,
                                    filePath: message.filePath,
                                  )
                                : _buildOpponentMessage(
                                    context,
                                    message.sender?.name ?? "مستخدم",
                                    message.message,
                                    _formatTime(message.createdAt),
                                    message.sender?.avatar ?? "",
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

            // Input Area
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 12.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: _showAttachmentOptions,
                            child: Icon(
                              Icons.link,
                              color: Colors.grey.shade400,
                              size: 24.sp,
                            ),
                          ),
                          SizedBox(width: 8.w),
                          GestureDetector(
                            onTap: () => _pickImage(ImageSource.camera),
                            child: Icon(
                              Icons.camera_alt_outlined,
                              color: Colors.grey.shade400,
                              size: 22.sp,
                            ),
                          ),
                          Expanded(
                            child: TextField(
                              controller: _messageController,
                              textAlign: TextAlign.right,
                              onSubmitted: (value) async {
                                if (value.isNotEmpty) {
                                  await context.read<ChatCubit>().sendMessage(
                                    chat.id,
                                    value,
                                  );
                                  _messageController.clear();
                                }
                              },
                              decoration: InputDecoration(
                                hintText: "الرسائل",
                                hintStyle: TextStyle(
                                  color: Colors.grey.shade400,
                                  fontSize: 14.sp,
                                ),
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 10.w,
                                  vertical: 10.h,
                                ),
                              ),
                            ),
                          ),
                          Icon(
                            Icons.sentiment_satisfied_alt_outlined,
                            color: Colors.grey.shade400,
                            size: 24.sp,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  GestureDetector(
                    onTap: () async {
                      if (_messageController.text.isNotEmpty) {
                        await context.read<ChatCubit>().sendMessage(
                          chat.id,
                          _messageController.text,
                        );
                        _messageController.clear();
                      } else {
                        // TODO: Implement voice recording
                      }
                    },
                    child: Container(
                      padding: EdgeInsets.all(12.r),
                      decoration: const BoxDecoration(
                        color: Color(0xFFC4C4C4),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _messageController.text.isNotEmpty
                            ? Icons.send_rounded
                            : Icons.mic_none_outlined,
                        color: Colors.white,
                        size: 24.sp,
                      ),
                    ),
                  ),
                ],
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
    String time,
    String avatarUrl, {
    String? type,
    String? filePath,
  }) {
    return Align(
      alignment: Alignment.centerRight,
      child: Padding(
        padding: EdgeInsets.only(bottom: 16.h, left: 20.w, right: 0),
        child: Container(
          width: 0.75.sw,
          padding: EdgeInsets.all(12.r),
          decoration: BoxDecoration(
            color: const Color(0xFFF0F0F0),
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                "انا",
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 8.h),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        if (type == 'image' && filePath != null)
                          Padding(
                            padding: EdgeInsets.only(bottom: 8.h),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8.r),
                              child: Image.network(
                                _getFileUrl(filePath),
                                fit: BoxFit.cover,
                                loadingBuilder:
                                    (context, child, loadingProgress) {
                                      if (loadingProgress == null) return child;
                                      return Container(
                                        color: Colors.grey.shade200,
                                        height: 150.h,
                                        width: 200.w,
                                        child: Center(
                                          child: CircularProgressIndicator(
                                            value:
                                                loadingProgress
                                                        .expectedTotalBytes !=
                                                    null
                                                ? loadingProgress
                                                          .cumulativeBytesLoaded /
                                                      loadingProgress
                                                          .expectedTotalBytes!
                                                : null,
                                          ),
                                        ),
                                      );
                                    },
                                errorBuilder: (context, error, stackTrace) =>
                                    Container(
                                      color: Colors.grey.shade200,
                                      height: 150.h,
                                      width: 200.w,
                                      child: const Icon(
                                        Icons.broken_image,
                                        size: 40,
                                      ),
                                    ),
                              ),
                            ),
                          )
                        else if (type == 'file' && filePath != null)
                          Padding(
                            padding: EdgeInsets.only(bottom: 8.h),
                            child: Container(
                              padding: EdgeInsets.all(8.r),
                              decoration: BoxDecoration(
                                color: Colors.blue.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.insert_drive_file,
                                    color: Colors.blue,
                                    size: 24.sp,
                                  ),
                                  SizedBox(width: 8.w),
                                  Flexible(
                                    child: Text(
                                      filePath.split('/').last,
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: Colors.blue,
                                        decoration: TextDecoration.underline,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        if (message.isNotEmpty)
                          Text(
                            message,
                            textAlign: TextAlign.right,
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: Colors.black87,
                              height: 1.4,
                            ),
                          ),
                      ],
                    ),
                  ),
                  SizedBox(width: 12.w),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8.r),
                    child: Image.network(
                      _getFileUrl(avatarUrl),
                      width: 35.r,
                      height: 35.r,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          Icon(Icons.person, size: 35.r),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(
                    Icons.done_all,
                    size: 16.sp,
                    color: Colors.green,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    time,
                    style: TextStyle(
                      fontSize: 10.sp,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ],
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
    String imageUrl, {
    String? type,
    String? filePath,
  }) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.only(bottom: 16.h, right: 20.w, left: 0),
        child: Container(
          width: 0.75.sw,
          padding: EdgeInsets.all(12.r),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 8.h),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8.r),
                    child: Image.network(
                      _getFileUrl(imageUrl),
                      width: 35.r,
                      height: 35.r,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          Icon(Icons.person, size: 35.r),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (type == 'image' && filePath != null)
                          Padding(
                            padding: EdgeInsets.only(bottom: 8.h),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8.r),
                              child: Image.network(
                                _getFileUrl(filePath),
                                fit: BoxFit.cover,
                                loadingBuilder:
                                    (context, child, loadingProgress) {
                                      if (loadingProgress == null) return child;
                                      return Container(
                                        color: Colors.grey.shade200,
                                        height: 150.h,
                                        width: 200.w,
                                        child: Center(
                                          child: CircularProgressIndicator(
                                            value:
                                                loadingProgress
                                                        .expectedTotalBytes !=
                                                    null
                                                ? loadingProgress
                                                          .cumulativeBytesLoaded /
                                                      loadingProgress
                                                          .expectedTotalBytes!
                                                : null,
                                          ),
                                        ),
                                      );
                                    },
                                errorBuilder: (context, error, stackTrace) =>
                                    Container(
                                      color: Colors.grey.shade200,
                                      height: 150.h,
                                      width: 200.w,
                                      child: const Icon(
                                        Icons.broken_image,
                                        size: 40,
                                      ),
                                    ),
                              ),
                            ),
                          )
                        else if (type == 'file' && filePath != null)
                          Padding(
                            padding: EdgeInsets.only(bottom: 8.h),
                            child: Container(
                              padding: EdgeInsets.all(8.r),
                              decoration: BoxDecoration(
                                color: Colors.blue.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.insert_drive_file,
                                    color: Colors.blue,
                                    size: 24.sp,
                                  ),
                                  SizedBox(width: 8.w),
                                  Flexible(
                                    child: Text(
                                      filePath.split('/').last,
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: Colors.blue,
                                        decoration: TextDecoration.underline,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        if (message.isNotEmpty)
                          Text(
                            message,
                            textAlign: TextAlign.right,
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: Colors.black87,
                              height: 1.4,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(
                    Icons.done_all,
                    size: 16.sp,
                    color: Colors.green,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    time,
                    style: TextStyle(
                      fontSize: 10.sp,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
