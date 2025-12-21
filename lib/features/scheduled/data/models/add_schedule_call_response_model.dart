import 'package:json_annotation/json_annotation.dart';

part 'add_schedule_call_response_model.g.dart';

@JsonSerializable()
class AddScheduleCallResponseModel {
  @JsonKey(name: 'caller_id')
  final int? callerId;

  @JsonKey(name: 'receiver_id')
  final String? receiverId;

  @JsonKey(name: 'call_date_time')
  final String? callDateTime;

  @JsonKey(name: 'duration_minutes')
  final String? durationMinutes;

  final String? reason;
  final String? type;
  final String? status;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  final int? id;

  final ScheduleCallUserModel? receiver;

  const AddScheduleCallResponseModel({
    this.callerId,
    this.receiverId,
    this.callDateTime,
    this.durationMinutes,
    this.reason,
    this.type,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.id,
    this.receiver,
  });

  factory AddScheduleCallResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AddScheduleCallResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$AddScheduleCallResponseModelToJson(this);
}

@JsonSerializable()
class ScheduleCallUserModel {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String? avatar;
  final String? bio;

  @JsonKey(name: 'truecaller_name')
  final String? truecallerName;

  @JsonKey(name: 'is_verified')
  final bool? isVerified;

  @JsonKey(name: 'otp_expires_at')
  final String? otpExpiresAt;

  @JsonKey(name: 'fcm_token')
  final String? fcmToken;

  @JsonKey(name: 'created_at')
  final String createdAt;

  @JsonKey(name: 'updated_at')
  final String updatedAt;

  const ScheduleCallUserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.avatar,
    this.bio,
    this.truecallerName,
    this.isVerified,
    this.otpExpiresAt,
    this.fcmToken,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ScheduleCallUserModel.fromJson(Map<String, dynamic> json) =>
      _$ScheduleCallUserModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ScheduleCallUserModelToJson(this);
}
