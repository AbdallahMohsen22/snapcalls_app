import 'package:json_annotation/json_annotation.dart';
import 'package:snapcalls_app/features/auth/data/models/user_model.dart';

part 'message_model.g.dart';

@JsonSerializable()
class MessageModel {
  final int id;
  @JsonKey(name: 'chat_id')
  final int chatId;
  @JsonKey(name: 'sender_id')
  final int senderId;
  final String message;
  final String? type;
  @JsonKey(name: 'file_path')
  final String? filePath;
  @JsonKey(name: 'is_edited')
  final bool? isEdited;
  @JsonKey(name: 'edited_at')
  final String? editedAt;
  @JsonKey(name: 'is_deleted')
  final bool? isDeleted;
  @JsonKey(name: 'deleted_at')
  final String? deletedAt;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  final UserModel? sender;

  MessageModel({
    required this.id,
    required this.chatId,
    required this.senderId,
    required this.message,
    this.type,
    this.filePath,
    this.isEdited,
    this.editedAt,
    this.isDeleted,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.sender,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) =>
      _$MessageModelFromJson(json);
  Map<String, dynamic> toJson() => _$MessageModelToJson(this);
}
