import 'package:json_annotation/json_annotation.dart';
import 'package:snapcalls_app/features/auth/data/models/user_model.dart';

part 'call_session_response_model.g.dart';

@JsonSerializable()
class CallSessionResponseModel {
  final int id;
  @JsonKey(name: 'caller_id')
  final int callerId;
  @JsonKey(name: 'receiver_id')
  final int? receiverId;
  @JsonKey(name: 'group_id')
  final int? groupId;
  @JsonKey(name: 'scheduled_call_id')
  final int? scheduledCallId;
  final String type; // 'video' or 'audio'
  final String status;
  @JsonKey(name: 'started_at')
  final DateTime? startedAt;
  @JsonKey(name: 'ended_at')
  final DateTime? endedAt;
  @JsonKey(name: 'duration_seconds')
  final int? durationSeconds;
  @JsonKey(name: 'channel_name')
  final String? channelName;
  @JsonKey(name: 'token')
  final String? token;
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;
  final UserModel? caller;
  final UserModel? receiver;

  CallSessionResponseModel({
    required this.id,
    required this.callerId,
    this.receiverId,
    this.groupId,
    this.scheduledCallId,
    required this.type,
    required this.status,
    this.startedAt,
    this.endedAt,
    this.durationSeconds,
    this.channelName,
    this.token,
    this.createdAt,
    this.updatedAt,
    this.caller,
    this.receiver,
  });

  factory CallSessionResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CallSessionResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$CallSessionResponseModelToJson(this);
}

