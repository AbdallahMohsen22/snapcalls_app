import 'package:json_annotation/json_annotation.dart';

part 'update_fcm_token_response_model.g.dart';

@JsonSerializable()
class UpdateFCMTokenResponseModel {
  final String message;
  final UpdateFCMTokenUserModel user;

  const UpdateFCMTokenResponseModel({
    required this.message,
    required this.user,
  });

  factory UpdateFCMTokenResponseModel.fromJson(Map<String, dynamic> json) =>
      _$UpdateFCMTokenResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$UpdateFCMTokenResponseModelToJson(this);
}

@JsonSerializable()
class UpdateFCMTokenUserModel {
  final int id;
  final String? name;
  final String? email;
  final String? phone;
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

  const UpdateFCMTokenUserModel({
    required this.id,
    this.name,
    this.email,
    this.phone,
    this.avatar,
    this.bio,
    this.truecallerName,
    this.isVerified,
    this.otpExpiresAt,
    this.fcmToken,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UpdateFCMTokenUserModel.fromJson(Map<String, dynamic> json) =>
      _$UpdateFCMTokenUserModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$UpdateFCMTokenUserModelToJson(this);
}
