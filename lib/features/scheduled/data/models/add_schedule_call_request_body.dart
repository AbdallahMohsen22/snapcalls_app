import 'package:json_annotation/json_annotation.dart';

part 'add_schedule_call_request_body.g.dart';

@JsonSerializable()
class AddScheduleCallRequestBody {
  @JsonKey(name: 'receiver_id')
  final int receiverId;

  @JsonKey(name: 'call_date_time')
  final String callDateTime;

  @JsonKey(name: 'duration_minutes')
  final int durationMinutes;

  final String type;
  final String reason;

  const AddScheduleCallRequestBody({
    required this.receiverId,
    required this.callDateTime,
    required this.durationMinutes,
    required this.type,
    required this.reason,
  });

  factory AddScheduleCallRequestBody.fromJson(Map<String, dynamic> json) =>
      _$AddScheduleCallRequestBodyFromJson(json);

  Map<String, dynamic> toJson() =>
      _$AddScheduleCallRequestBodyToJson(this);
}
