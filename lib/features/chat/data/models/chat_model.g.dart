// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChatModel _$ChatModelFromJson(Map<String, dynamic> json) => ChatModel(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String?,
  description: json['description'] as String?,
  type: json['type'] as String?,
  createdBy: (json['created_by'] as num?)?.toInt(),
  updatedAt: json['updated_at'] as String?,
  createdAt: json['created_at'] as String?,
  participants: (json['participants'] as List<dynamic>?)
      ?.map((e) => ParticipantModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ChatModelToJson(ChatModel instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'type': instance.type,
  'created_by': instance.createdBy,
  'updated_at': instance.updatedAt,
  'created_at': instance.createdAt,
  'participants': instance.participants,
};

ParticipantModel _$ParticipantModelFromJson(Map<String, dynamic> json) =>
    ParticipantModel(
      id: (json['id'] as num).toInt(),
      chatId: (json['chat_id'] as num).toInt(),
      userId: (json['user_id'] as num).toInt(),
      role: json['role'] as String,
      joinedAt: json['joined_at'] as String?,
      lastReadAt: json['last_read_at'] as String?,
      isMuted: json['is_muted'] as bool?,
      isArchived: json['is_archived'] as bool?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      user: json['user'] == null
          ? null
          : UserModel.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ParticipantModelToJson(ParticipantModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'chat_id': instance.chatId,
      'user_id': instance.userId,
      'role': instance.role,
      'joined_at': instance.joinedAt,
      'last_read_at': instance.lastReadAt,
      'is_muted': instance.isMuted,
      'is_archived': instance.isArchived,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'user': instance.user,
    };
