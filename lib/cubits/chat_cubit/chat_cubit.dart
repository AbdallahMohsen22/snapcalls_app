import 'package:snapcalls_app/generated/l10n.dart';
import 'package:snapcalls_app/core/utils/api_error_message.dart';
import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:snapcalls_app/features/chat/data/repositories/chat_repository.dart';
import 'package:snapcalls_app/features/chat/data/models/message_model.dart';
import 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  final ChatRepository _chatRepository;

  ChatCubit(this._chatRepository) : super(const ChatState.initial());

  int _currentPage = 1;
  bool _hasReachedMax = false;
  final List<MessageModel> _allMessages = [];

  Future<void> createChat({
    required List<int> participantIds,
    String? description,
  }) async {
    emit(const ChatState.createChatLoading());
    try {
      final response = await _chatRepository.createChat(
        participantIds: participantIds,
        description: description,
      );
      if (response.status == 'success' && response.data != null) {
        emit(ChatState.createChatSuccess(chat: response.data!));
      } else {
        emit(
          ChatState.createChatError(
            message: response.message ?? S.current.somethingWentWrong,
          ),
        );
      }
    } catch (e) {
      emit(ChatState.createChatError(message: apiErrorMessage(e)));
    }
  }

  Future<void> getChatMessages(int chatId, {bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
      _hasReachedMax = false;
      _allMessages.clear();
    }

    if (_hasReachedMax && !refresh) return;

    if (refresh) {
      emit(const ChatState.getMessagesLoading());
    }

    try {
      final response = await _chatRepository.getChatMessages(
        chatId,
        page: _currentPage,
      );
      if (response.status == 'success' && response.data != null) {
        final messages = response.data!.data ?? [];
        _allMessages.addAll(messages.reversed.toList());

        _hasReachedMax = response.data!.nextPageUrl == null;
        if (!_hasReachedMax) {
          _currentPage++;
        }

        emit(
          ChatState.getMessagesSuccess(
            messages: List.from(_allMessages),
            hasReachedMax: _hasReachedMax,
          ),
        );
      } else {
        emit(ChatState.getMessagesError(message: S.current.somethingWentWrong));
      }
    } catch (e) {
      emit(ChatState.getMessagesError(message: apiErrorMessage(e)));
    }
  }

  Future<void> sendMessage(int chatId, String message) async {
    // We don't want to emit sendMessageLoading if it breaks the message list display
    // but the state UI might need it.
    try {
      final response = await _chatRepository.sendMessage(chatId, message);
      if (response.status == 'success' && response.data != null) {
        _allMessages.insert(0, response.data!); // Add to top for list view
        emit(ChatState.sendMessageSuccess(message: response.data!));
        emit(
          ChatState.getMessagesSuccess(
            messages: List.from(_allMessages),
            hasReachedMax: _hasReachedMax,
          ),
        );
      } else {
        emit(
          ChatState.sendMessageError(
            message: response.message ?? S.current.somethingWentWrong,
          ),
        );
      }
    } catch (e) {
      emit(ChatState.sendMessageError(message: apiErrorMessage(e)));
    }
  }

  Future<void> sendFileMessage({
    required int chatId,
    required File file,
    required String type,
  }) async {
    emit(const ChatState.sendMessageLoading());
    try {
      final response = await _chatRepository.sendFileMessage(
        chatId: chatId,
        file: file,
        type: type,
      );
      if (response.status == 'success' && response.data != null) {
        _allMessages.insert(0, response.data!);
        emit(ChatState.sendMessageSuccess(message: response.data!));
        emit(
          ChatState.getMessagesSuccess(
            messages: List.from(_allMessages),
            hasReachedMax: _hasReachedMax,
          ),
        );
      } else {
        emit(
          ChatState.sendMessageError(
            message: response.message ?? S.current.somethingWentWrong,
          ),
        );
      }
    } catch (e) {
      emit(ChatState.sendMessageError(message: apiErrorMessage(e)));
    }
  }
}
