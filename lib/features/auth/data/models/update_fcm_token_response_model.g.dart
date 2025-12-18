// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_fcm_token_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateFCMTokenResponseModel _$UpdateFCMTokenResponseModelFromJson(
        Map<String, dynamic> json) =>
    UpdateFCMTokenResponseModel(
      message: json['message'] as String,
      user: UpdateFCMTokenUserModel.fromJson(
          json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UpdateFCMTokenResponseModelToJson(
        UpdateFCMTokenResponseModel instance) =>
    <String, dynamic>{
      'message': instance.message,
      'user': instance.user,
    };

UpdateFCMTokenUserModel _$UpdateFCMTokenUserModelFromJson(
        Map<String, dynamic> json) =>
    UpdateFCMTokenUserModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      avatar: json['avatar'] as String?,
      bio: json['bio'] as String?,
      truecallerName: json['truecaller_name'] as String?,
      isVerified: json['is_verified'] as bool?,
      otpExpiresAt: json['otp_expires_at'] as String?,
      fcmToken: json['fcm_token'] as String?,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
    );

Map<String, dynamic> _$UpdateFCMTokenUserModelToJson(
        UpdateFCMTokenUserModel instance) =>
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
