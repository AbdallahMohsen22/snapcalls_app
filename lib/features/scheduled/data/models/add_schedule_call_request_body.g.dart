// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_schedule_call_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddScheduleCallRequestBody _$AddScheduleCallRequestBodyFromJson(
  Map<String, dynamic> json,
) => AddScheduleCallRequestBody(
  receiverId: (json['receiver_id'] as num).toInt(),
  callDateTime: json['call_date_time'] as String,
  durationMinutes: (json['duration_minutes'] as num?)?.toInt(),
  type: json['type'] as String,
  reason: json['reason'] as String,
  duration: json['duration'] as String?,
);

Map<String, dynamic> _$AddScheduleCallRequestBodyToJson(
  AddScheduleCallRequestBody instance,
) => <String, dynamic>{
  'receiver_id': instance.receiverId,
  'call_date_time': instance.callDateTime,
  if (instance.durationMinutes != null)
    'duration_minutes': instance.durationMinutes,
  'type': instance.type,
  'reason': instance.reason,
  if (instance.duration != null) 'duration': instance.duration,
};
