// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessageModel _$MessageModelFromJson(Map<String, dynamic> json) => MessageModel(
  id: (json['id'] as num).toInt(),
  chatId: (json['chat_id'] as num).toInt(),
  senderId: (json['sender_id'] as num).toInt(),
  message: json['message'] as String,
  type: json['type'] as String?,
  filePath: json['file_path'] as String?,
  isEdited: json['is_edited'] as bool?,
  editedAt: json['edited_at'] as String?,
  isDeleted: json['is_deleted'] as bool?,
  deletedAt: json['deleted_at'] as String?,
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
  sender: json['sender'] == null
      ? null
      : UserModel.fromJson(json['sender'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MessageModelToJson(MessageModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'chat_id': instance.chatId,
      'sender_id': instance.senderId,
      'message': instance.message,
      'type': instance.type,
      'file_path': instance.filePath,
      'is_edited': instance.isEdited,
      'edited_at': instance.editedAt,
      'is_deleted': instance.isDeleted,
      'deleted_at': instance.deletedAt,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'sender': instance.sender,
    };
