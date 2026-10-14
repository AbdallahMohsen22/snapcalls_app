import 'package:json_annotation/json_annotation.dart';

part 'add_schedule_call_request_body.g.dart';

@JsonSerializable()
class AddScheduleCallRequestBody {
  @JsonKey(name: 'receiver_id')
  final int receiverId;

  @JsonKey(name: 'call_date_time')
  final String callDateTime;

  /// Null for an open-ended call (no time limit); the key is then omitted
  /// from the request entirely.
  @JsonKey(name: 'duration_minutes', includeIfNull: false)
  final int? durationMinutes;

  final String type;
  final String reason;

  /// Optional: set to 'open' for open-ended scheduled call
  @JsonKey(name: 'duration', includeIfNull: false)
  final String? duration;

  const AddScheduleCallRequestBody({
    required this.receiverId,
    required this.callDateTime,
    this.durationMinutes,
    required this.type,
    required this.reason,
    this.duration,
  });

  factory AddScheduleCallRequestBody.fromJson(Map<String, dynamic> json) =>
      _$AddScheduleCallRequestBodyFromJson(json);

  Map<String, dynamic> toJson() => _$AddScheduleCallRequestBodyToJson(this);
}
