// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_chat_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateChatRequestBody _$CreateChatRequestBodyFromJson(
  Map<String, dynamic> json,
) => CreateChatRequestBody(
  type: json['type'] as String,
  participantIds: (json['participant_ids'] as List<dynamic>)
      .map((e) => (e as num).toInt())
      .toList(),
  description: json['description'] as String?,
);

Map<String, dynamic> _$CreateChatRequestBodyToJson(
  CreateChatRequestBody instance,
) => <String, dynamic>{
  'type': instance.type,
  'participant_ids': instance.participantIds,
  'description': instance.description,
};
