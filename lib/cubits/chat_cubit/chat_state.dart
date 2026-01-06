import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:snapcalls_app/features/chat/data/models/chat_model.dart';
import 'package:snapcalls_app/features/chat/data/models/message_model.dart';

part 'chat_state.freezed.dart';

@freezed
class ChatState with _$ChatState {
  const factory ChatState.initial() = _Initial;

  // Create Chat
  const factory ChatState.createChatLoading() = _CreateChatLoading;
  const factory ChatState.createChatSuccess({required ChatModel chat}) =
      _CreateChatSuccess;
  const factory ChatState.createChatError({required String message}) =
      _CreateChatError;

  // Get Messages
  const factory ChatState.getMessagesLoading() = _GetMessagesLoading;
  const factory ChatState.getMessagesSuccess({
    required List<MessageModel> messages,
    required bool hasReachedMax,
  }) = _GetMessagesSuccess;
  const factory ChatState.getMessagesError({required String message}) =
      _GetMessagesError;

  // Send Message
  const factory ChatState.sendMessageLoading() = _SendMessageLoading;
  const factory ChatState.sendMessageSuccess({required MessageModel message}) =
      _SendMessageSuccess;
  const factory ChatState.sendMessageError({required String message}) =
      _SendMessageError;

  // New message received (for real-time simulation or just appending)
  const factory ChatState.newMessageReceived({required MessageModel message}) =
      _NewMessageReceived;
}
