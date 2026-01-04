import 'package:json_annotation/json_annotation.dart';
import 'package:snapcalls_app/features/auth/data/models/user_model.dart';

part 'call_session_response_model.g.dart';

@JsonSerializable()
class CallSessionResponseModel {
  final String? role;
  final CallSessionModel? session;
  final String? channel;
  final String? agoraToken;

  CallSessionResponseModel({
    this.role,
    this.session,
    this.channel,
    this.agoraToken,
  });

  CallSessionResponseModel copyWith({
    String? role,
    CallSessionModel? session,
    String? channel,
    String? agoraToken,
  }) {
    return CallSessionResponseModel(
      role: role ?? this.role,
      session: session ?? this.session,
      channel: channel ?? this.channel,
      agoraToken: agoraToken ?? this.agoraToken,
    );
  }

  // Getters for components that still expect the old flat structure
  int get id => session?.id ?? 0;
  int get callerId => session?.callerId ?? 0;
  int? get receiverId => session?.receiverId;
  int? get scheduledCallId => session?.scheduledCallId;
  String get type => session?.type ?? 'audio';
  String get status => session?.status ?? 'unknown';
  String? get channelName => channel ?? session?.agoraChannel;
  String? get token => agoraToken ?? session?.token;
  UserModel? get receiver => session?.receiver;
  UserModel? get caller => session?.caller;
  int? get durationSeconds => session?.durationSeconds;

  factory CallSessionResponseModel.fromJson(Map<String, dynamic> json) {
    // Handle both old flat structure and new nested structure
    if (json.containsKey('session')) {
      return _$CallSessionResponseModelFromJson(json);
    } else {
      // If it's the old flat structure, we can map it to the session field
      return CallSessionResponseModel(
        session: CallSessionModel.fromJson(json),
        channel: json['channel_name'] as String?,
        agoraToken: json['token'] as String?,
      );
    }
  }

  Map<String, dynamic> toJson() => _$CallSessionResponseModelToJson(this);
}

@JsonSerializable()
class CallSessionModel {
  final int id;
  @JsonKey(name: 'caller_id')
  final int callerId;
  @JsonKey(name: 'receiver_id')
  final int? receiverId;
  @JsonKey(name: 'group_id')
  final int? groupId;
  @JsonKey(name: 'scheduled_call_id')
  final int? scheduledCallId;
  final String? type; // 'video' or 'audio'
  final String status;
  @JsonKey(name: 'start_time')
  final DateTime? startTime;
  @JsonKey(name: 'started_at') // Support old key
  final DateTime? startedAt;
  @JsonKey(name: 'ended_at')
  final DateTime? endedAt;
  @JsonKey(name: 'duration_seconds')
  final int? durationSeconds;
  @JsonKey(name: 'agora_channel')
  final String? agoraChannel;
  @JsonKey(name: 'channel_name') // Support old key
  final String? channelName;
  @JsonKey(name: 'token')
  final String? token;
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;
  final UserModel? caller;
  final UserModel? receiver;

  CallSessionModel({
    required this.id,
    required this.callerId,
    this.receiverId,
    this.groupId,
    this.scheduledCallId,
    this.type,
    required this.status,
    this.startTime,
    this.startedAt,
    this.endedAt,
    this.durationSeconds,
    this.agoraChannel,
    this.channelName,
    this.token,
    this.createdAt,
    this.updatedAt,
    this.caller,
    this.receiver,
  });

  CallSessionModel copyWith({
    int? id,
    int? callerId,
    int? receiverId,
    int? groupId,
    int? scheduledCallId,
    String? type,
    String? status,
    DateTime? startTime,
    DateTime? startedAt,
    DateTime? endedAt,
    int? durationSeconds,
    String? agoraChannel,
    String? channelName,
    String? token,
    DateTime? createdAt,
    DateTime? updatedAt,
    UserModel? caller,
    UserModel? receiver,
  }) {
    return CallSessionModel(
      id: id ?? this.id,
      callerId: callerId ?? this.callerId,
      receiverId: receiverId ?? this.receiverId,
      groupId: groupId ?? this.groupId,
      scheduledCallId: scheduledCallId ?? this.scheduledCallId,
      type: type ?? this.type,
      status: status ?? this.status,
      startTime: startTime ?? this.startTime,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      agoraChannel: agoraChannel ?? this.agoraChannel,
      channelName: channelName ?? this.channelName,
      token: token ?? this.token,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      caller: caller ?? this.caller,
      receiver: receiver ?? this.receiver,
    );
  }

  factory CallSessionModel.fromJson(Map<String, dynamic> json) =>
      _$CallSessionModelFromJson(json);

  Map<String, dynamic> toJson() => _$CallSessionModelToJson(this);
}
