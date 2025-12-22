// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterResponseModel _$RegisterResponseModelFromJson(
        Map<String, dynamic> json) =>
    RegisterResponseModel(
      status: json['status'] as bool,
      message: json['message'] as String?,
      user: json['user'] == null
          ? null
          : RegisterUserModel.fromJson(json['user'] as Map<String, dynamic>),
      token: json['token'] as String?,
      errors: json['errors'] == null
          ? null
          : RegisterErrorsModel.fromJson(
              json['errors'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RegisterResponseModelToJson(
        RegisterResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'user': instance.user,
      'token': instance.token,
      'errors': instance.errors,
    };

RegisterUserModel _$RegisterUserModelFromJson(Map<String, dynamic> json) =>
    RegisterUserModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String,
      otpExpiresAt: json['otp_expires_at'] as String?,
      avatar: json['avatar'] as String?,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
    );

Map<String, dynamic> _$RegisterUserModelToJson(RegisterUserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'phone': instance.phone,
      'email': instance.email,
      'otp_expires_at': instance.otpExpiresAt,
      'avatar': instance.avatar,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

RegisterErrorsModel _$RegisterErrorsModelFromJson(Map<String, dynamic> json) =>
    RegisterErrorsModel(
      phone:
          (json['phone'] as List<dynamic>?)?.map((e) => e as String).toList(),
      email:
          (json['email'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$RegisterErrorsModelToJson(
        RegisterErrorsModel instance) =>
    <String, dynamic>{
      'phone': instance.phone,
      'email': instance.email,
    };
