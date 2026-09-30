// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  email: json['email'] as String,
  phone: json['phone'] as String,
  avatar: json['avatar'] as String?,
  avatarUrl: json['avatar_url'] as String?,
  bio: json['bio'] as String?,
  truecallerName: json['truecaller_name'] as String?,
  isVerified: json['is_verified'] as bool,
  otpExpiresAt: json['otp_expires_at'] as String?,
  fcmToken: json['fcm_token'] as String?,
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
  callBalance: (json['call_balance'] as num?)?.toInt(),
  groupCallBalance: (json['group_call_balance'] as num?)?.toInt(),
);

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'email': instance.email,
  'phone': instance.phone,
  'avatar': instance.avatar,
  'avatar_url': instance.avatarUrl,
  'bio': instance.bio,
  'truecaller_name': instance.truecallerName,
  'is_verified': instance.isVerified,
  'otp_expires_at': instance.otpExpiresAt,
  'fcm_token': instance.fcmToken,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
  'call_balance': instance.callBalance,
  'group_call_balance': instance.groupCallBalance,
};
