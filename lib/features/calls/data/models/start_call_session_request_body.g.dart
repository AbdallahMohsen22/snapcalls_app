// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'start_call_session_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StartCallSessionRequestBody _$StartCallSessionRequestBodyFromJson(
  Map<String, dynamic> json,
) => StartCallSessionRequestBody(
  scheduledCallId: (json['scheduled_call_id'] as num?)?.toInt(),
  receiverId: (json['receiver_id'] as num?)?.toInt(),
  type: json['type'] as String,
  duration: json['duration'] as String?,
  reason: json['reason'] as String?,
);

Map<String, dynamic> _$StartCallSessionRequestBodyToJson(
  StartCallSessionRequestBody instance,
) => <String, dynamic>{
  'scheduled_call_id': instance.scheduledCallId,
  'receiver_id': instance.receiverId,
  'type': instance.type,
  'duration': instance.duration,
  'reason': ?instance.reason,
};
