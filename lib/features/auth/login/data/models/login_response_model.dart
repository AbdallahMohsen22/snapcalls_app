import 'package:json_annotation/json_annotation.dart';

part 'login_response_model.g.dart';

@JsonSerializable()
class LoginResponseModel {
  final bool status;
  final String message;
  final LoginUserModel user;
  final String token;

  const LoginResponseModel({
    required this.status,
    required this.message,
    required this.user,
    required this.token,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$LoginResponseModelToJson(this);
}

@JsonSerializable()
class LoginUserModel {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String? avatar;
  final String? bio;

  @JsonKey(name: 'truecaller_name')
  final String? truecallerName;

  @JsonKey(name: 'is_verified')
  final bool isVerified;

  @JsonKey(name: 'otp_expires_at')
  final String? otpExpiresAt;

  @JsonKey(name: 'fcm_token')
  final String? fcmToken;

  @JsonKey(name: 'created_at')
  final String createdAt;

  @JsonKey(name: 'updated_at')
  final String updatedAt;

  const LoginUserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.avatar,
    this.bio,
    this.truecallerName,
    required this.isVerified,
    this.otpExpiresAt,
    this.fcmToken,
    required this.createdAt,
    required this.updatedAt,
  });

  factory LoginUserModel.fromJson(Map<String, dynamic> json) =>
      _$LoginUserModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$LoginUserModelToJson(this);
}
