// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'call_session_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CallSessionResponseModel _$CallSessionResponseModelFromJson(
  Map<String, dynamic> json,
) => CallSessionResponseModel(
  role: json['role'] as String?,
  session: json['session'] == null
      ? null
      : CallSessionModel.fromJson(json['session'] as Map<String, dynamic>),
  channel: json['channel'] as String?,
  agoraToken: json['agoraToken'] as String?,
);

Map<String, dynamic> _$CallSessionResponseModelToJson(
  CallSessionResponseModel instance,
) => <String, dynamic>{
  'role': instance.role,
  'session': instance.session,
  'channel': instance.channel,
  'agoraToken': instance.agoraToken,
};

CallSessionModel _$CallSessionModelFromJson(Map<String, dynamic> json) =>
    CallSessionModel(
      id: (json['id'] as num).toInt(),
      callerId: (json['caller_id'] as num).toInt(),
      receiverId: (json['receiver_id'] as num?)?.toInt(),
      groupId: (json['group_id'] as num?)?.toInt(),
      scheduledCallId: (json['scheduled_call_id'] as num?)?.toInt(),
      type: json['type'] as String?,
      status: json['status'] as String,
      startTime: json['start_time'] == null
          ? null
          : DateTime.parse(json['start_time'] as String),
      startedAt: json['started_at'] == null
          ? null
          : DateTime.parse(json['started_at'] as String),
      endedAt: json['ended_at'] == null
          ? null
          : DateTime.parse(json['ended_at'] as String),
      durationSeconds: (json['duration_seconds'] as num?)?.toInt(),
      agoraChannel: json['agora_channel'] as String?,
      channelName: json['channel_name'] as String?,
      token: json['token'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
      caller: json['caller'] == null
          ? null
          : UserModel.fromJson(json['caller'] as Map<String, dynamic>),
      receiver: json['receiver'] == null
          ? null
          : UserModel.fromJson(json['receiver'] as Map<String, dynamic>),
      durationLimitMinutes: parseCallDurationLimit(json['duration']),
      reason: json['reason'] as String?,
    );

Map<String, dynamic> _$CallSessionModelToJson(CallSessionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'caller_id': instance.callerId,
      'receiver_id': instance.receiverId,
      'group_id': instance.groupId,
      'scheduled_call_id': instance.scheduledCallId,
      'type': instance.type,
      'status': instance.status,
      'start_time': instance.startTime?.toIso8601String(),
      'started_at': instance.startedAt?.toIso8601String(),
      'ended_at': instance.endedAt?.toIso8601String(),
      'duration_seconds': instance.durationSeconds,
      'agora_channel': instance.agoraChannel,
      'channel_name': instance.channelName,
      'token': instance.token,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'caller': instance.caller,
      'receiver': instance.receiver,
      'duration': instance.durationLimitMinutes,
      'reason': instance.reason,
    };
