import 'package:json_annotation/json_annotation.dart';

part 'update_scheduled_call_duration_request_body.g.dart';

@JsonSerializable()
class UpdateScheduledCallDurationRequestBody {
  @JsonKey(name: 'duration_minutes')
  final int durationMinutes;

  UpdateScheduledCallDurationRequestBody({
    required this.durationMinutes,
  });

  factory UpdateScheduledCallDurationRequestBody.fromJson(Map<String, dynamic> json) =>
      _$UpdateScheduledCallDurationRequestBodyFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateScheduledCallDurationRequestBodyToJson(this);
}

