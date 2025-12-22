import 'package:json_annotation/json_annotation.dart';

part 'register_response_model.g.dart';

@JsonSerializable()
class RegisterResponseModel {
  final bool status;
  final String? message;
  final RegisterUserModel? user;
  final String? token;
  final RegisterErrorsModel? errors;

  const RegisterResponseModel({
    required this.status,
    this.message,
    this.user,
    this.token,
    this.errors,
  });

  factory RegisterResponseModel.fromJson(Map<String, dynamic> json) =>
      _$RegisterResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$RegisterResponseModelToJson(this);
}

@JsonSerializable()
class RegisterUserModel {
  final int id;
  final String name;
  final String phone;
  final String email;

  @JsonKey(name: 'otp_expires_at')
  final String? otpExpiresAt;

  final String? avatar;

  @JsonKey(name: 'created_at')
  final String createdAt;

  @JsonKey(name: 'updated_at')
  final String updatedAt;

  const RegisterUserModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    this.otpExpiresAt,
    this.avatar,
    required this.createdAt,
    required this.updatedAt,
  });

  factory RegisterUserModel.fromJson(Map<String, dynamic> json) =>
      _$RegisterUserModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$RegisterUserModelToJson(this);
}

@JsonSerializable()
class RegisterErrorsModel {
  final List<String>? phone;
  final List<String>? email;

  const RegisterErrorsModel({
    this.phone,
    this.email,
  });

  factory RegisterErrorsModel.fromJson(Map<String, dynamic> json) =>
      _$RegisterErrorsModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$RegisterErrorsModelToJson(this);
}
