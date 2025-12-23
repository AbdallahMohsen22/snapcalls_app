// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_scheduled_call_duration_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateScheduledCallDurationRequestBody
    _$UpdateScheduledCallDurationRequestBodyFromJson(
            Map<String, dynamic> json) =>
        UpdateScheduledCallDurationRequestBody(
          durationMinutes: (json['duration_minutes'] as num).toInt(),
        );

Map<String, dynamic> _$UpdateScheduledCallDurationRequestBodyToJson(
        UpdateScheduledCallDurationRequestBody instance) =>
    <String, dynamic>{
      'duration_minutes': instance.durationMinutes,
    };
