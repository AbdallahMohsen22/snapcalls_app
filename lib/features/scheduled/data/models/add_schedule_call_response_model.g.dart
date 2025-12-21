// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_schedule_call_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddScheduleCallResponseModel _$AddScheduleCallResponseModelFromJson(
        Map<String, dynamic> json) =>
    AddScheduleCallResponseModel(
      callerId: (json['caller_id'] as num?)?.toInt(),
      receiverId: (json['receiver_id'] as num?)?.toInt(),
      callDateTime: json['call_date_time'] as String?,
      durationMinutes: (json['duration_minutes'] as num?)?.toInt(),
      reason: json['reason'] as String?,
      type: json['type'] as String?,
      status: json['status'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      id: (json['id'] as num?)?.toInt(),
      receiver: json['receiver'] == null
          ? null
          : ScheduleCallUserModel.fromJson(
              json['receiver'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AddScheduleCallResponseModelToJson(
        AddScheduleCallResponseModel instance) =>
    <String, dynamic>{
      'caller_id': instance.callerId,
      'receiver_id': instance.receiverId,
      'call_date_time': instance.callDateTime,
      'duration_minutes': instance.durationMinutes,
      'reason': instance.reason,
      'type': instance.type,
      'status': instance.status,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'id': instance.id,
      'receiver': instance.receiver,
    };

ScheduleCallUserModel _$ScheduleCallUserModelFromJson(
        Map<String, dynamic> json) =>
    ScheduleCallUserModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      avatar: json['avatar'] as String?,
      bio: json['bio'] as String?,
      truecallerName: json['truecaller_name'] as String?,
      isVerified: json['is_verified'] as bool?,
      otpExpiresAt: json['otp_expires_at'] as String?,
      fcmToken: json['fcm_token'] as String?,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
    );

Map<String, dynamic> _$ScheduleCallUserModelToJson(
        ScheduleCallUserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'phone': instance.phone,
      'avatar': instance.avatar,
      'bio': instance.bio,
      'truecaller_name': instance.truecallerName,
      'is_verified': instance.isVerified,
      'otp_expires_at': instance.otpExpiresAt,
      'fcm_token': instance.fcmToken,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
