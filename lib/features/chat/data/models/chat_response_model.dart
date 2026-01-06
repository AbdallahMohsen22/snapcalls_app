import 'package:json_annotation/json_annotation.dart';
import 'chat_model.dart';

part 'chat_response_model.g.dart';

@JsonSerializable()
class ChatResponseModel {
  final String status;
  final String? message;
  final ChatModel? data;

  ChatResponseModel({
    required this.status,
    this.message,
    this.data,
  });

  factory ChatResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ChatResponseModelFromJson(json);
  Map<String, dynamic> toJson() => _$ChatResponseModelToJson(this);
}
