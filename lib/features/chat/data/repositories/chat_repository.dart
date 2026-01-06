import 'dart:io';
import 'package:snapcalls_app/core/service/api_client.dart';
import 'package:snapcalls_app/features/chat/data/models/chat_response_model.dart';
import 'package:snapcalls_app/features/chat/data/models/messages_response_model.dart';
import 'package:snapcalls_app/features/chat/data/models/send_message_response_model.dart';
import 'package:snapcalls_app/features/chat/data/models/create_chat_request_body.dart';
import 'package:snapcalls_app/features/chat/data/models/send_message_request_body.dart';

class ChatRepository {
  final ApiClient _apiClient;

  ChatRepository(this._apiClient);

  Future<ChatResponseModel> createChat({
    required List<int> participantIds,
    String type = 'private',
    String? description,
  }) async {
    final requestBody = CreateChatRequestBody(
      type: type,
      participantIds: participantIds,
      description: description,
    );
    return await _apiClient.createChat(requestBody);
  }

  Future<MessagesResponseModel> getChatMessages(
    int chatId, {
    int page = 1,
  }) async {
    return await _apiClient.getChatMessages(chatId, page);
  }

  Future<SendMessageResponseModel> sendMessage(
    int chatId,
    String message,
  ) async {
    final requestBody = SendMessageRequestBody(message: message);
    return await _apiClient.sendMessage(chatId, requestBody);
  }

  Future<SendMessageResponseModel> sendFileMessage({
    required int chatId,
    required File file,
    required String type,
  }) async {
    return await _apiClient.sendFileMessage(chatId, file, type);
  }
}
