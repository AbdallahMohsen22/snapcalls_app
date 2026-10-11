import 'package:json_annotation/json_annotation.dart';

part 'start_call_session_request_body.g.dart';

@JsonSerializable()
class StartCallSessionRequestBody {
  @JsonKey(name: 'scheduled_call_id')
  final int? scheduledCallId;
  @JsonKey(name: 'receiver_id')
  final int? receiverId;
  final String type; // 'video' or 'audio'
  final String? duration; // e.g. 'open' for an open-ended call

  /// Why the caller is calling; omitted from the request when empty.
  @JsonKey(includeIfNull: false)
  final String? reason;

  StartCallSessionRequestBody({
    this.scheduledCallId,
    this.receiverId,
    required this.type,
    this.duration,
    this.reason,
  });

  factory StartCallSessionRequestBody.fromJson(Map<String, dynamic> json) =>
      _$StartCallSessionRequestBodyFromJson(json);

  Map<String, dynamic> toJson() => _$StartCallSessionRequestBodyToJson(this);
}
