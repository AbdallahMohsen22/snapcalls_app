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
                                    currentUser?.avatar != null
                                        ? "https://snapcall.coddiv.com/${currentUser!.avatar!}"
                                        : "https://i.pravatar.cc/150?img=3",
                                  )
                                : _buildOpponentMessage(
                                    context,
                                    message.sender?.name ?? "مستخدم",
                                    message.message,
                                    _formatTime(message.createdAt),
                                    message.sender?.avatar != null
                                        ? "https://snapcall.coddiv.com/${message.sender!.avatar!}"
                                        : "https://i.pravatar.cc/150?img=12",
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
                          Icon(
                            Icons.link,
                            color: Colors.grey.shade400,
                            size: 24.sp,
                          ),
                          SizedBox(width: 8.w),
                          Icon(
                            Icons.camera_alt_outlined,
                            color: Colors.grey.shade400,
                            size: 22.sp,
                          ),
                          Expanded(
                            child: TextField(
                              controller: _messageController,
                              textAlign: TextAlign.right,
                              onSubmitted: (value) {
                                if (value.isNotEmpty) {
                                  context.read<ChatCubit>().sendMessage(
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
                    onTap: () {
                      // Support voice call/send toggle if needed
                      if (_messageController.text.isNotEmpty) {
                        context.read<ChatCubit>().sendMessage(
                          chat.id,
                          _messageController.text,
                        );
                        _messageController.clear();
                      }
                    },
                    child: Container(
                      padding: EdgeInsets.all(12.r),
                      decoration: const BoxDecoration(
                        color: Color(0xFFC4C4C4),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.send_rounded,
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
    String avatarUrl,
  ) {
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
                    child: Text(
                      message,
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.black87,
                        height: 1.4,
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8.r),
                    child: Image.network(
                      avatarUrl,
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
    String imageUrl,
  ) {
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
                      imageUrl,
                      width: 35.r,
                      height: 35.r,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          Icon(Icons.person, size: 35.r),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Text(
                      message,
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.black87,
                        height: 1.4,
                      ),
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
