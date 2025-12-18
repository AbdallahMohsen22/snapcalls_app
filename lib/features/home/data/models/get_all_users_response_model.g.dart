// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_users_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllUsersResponseModel _$GetAllUsersResponseModelFromJson(
        Map<String, dynamic> json) =>
    GetAllUsersResponseModel(
      users: (json['users'] as List<dynamic>)
          .map((e) => AllUsersModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetAllUsersResponseModelToJson(
        GetAllUsersResponseModel instance) =>
    <String, dynamic>{
      'users': instance.users,
    };

AllUsersModel _$AllUsersModelFromJson(Map<String, dynamic> json) =>
    AllUsersModel(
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

Map<String, dynamic> _$AllUsersModelToJson(AllUsersModel instance) =>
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
