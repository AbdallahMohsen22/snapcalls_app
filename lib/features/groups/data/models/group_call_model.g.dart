// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_call_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GroupCallModel _$GroupCallModelFromJson(Map<String, dynamic> json) =>
    GroupCallModel(
      id: (json['id'] as num).toInt(),
      groupId: (json['group_id'] as num).toInt(),
      initiatorId: (json['initiator_id'] as num).toInt(),
      startTime: json['start_time'] == null
          ? null
          : DateTime.parse(json['start_time'] as String),
      endTime: json['end_time'] == null
          ? null
          : DateTime.parse(json['end_time'] as String),
      agoraChannel: json['agora_channel'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
      group: json['group'] == null
          ? null
          : GroupModel.fromJson(json['group'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GroupCallModelToJson(GroupCallModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'group_id': instance.groupId,
      'initiator_id': instance.initiatorId,
      'start_time': instance.startTime?.toIso8601String(),
      'end_time': instance.endTime?.toIso8601String(),
      'agora_channel': instance.agoraChannel,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'group': instance.group,
    };
