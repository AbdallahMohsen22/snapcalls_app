import 'package:json_annotation/json_annotation.dart';

part 'register_request_body.g.dart';

@JsonSerializable()
class RegisterRequestBody {
  final String name;
  final String email;
  final String phone;
  final String password;

  @JsonKey(name: 'password_confirmation')
  final String passwordConfirmation;
  final String avatar;

  @JsonKey(name: 'fcm_token')
  final String? fcmToken;


  const RegisterRequestBody({
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
    required this.passwordConfirmation,
    required this.avatar,
    this.fcmToken,
  });

  factory RegisterRequestBody.fromJson(Map<String, dynamic> json) =>
      _$RegisterRequestBodyFromJson(json);

  Map<String, dynamic> toJson() =>
      _$RegisterRequestBodyToJson(this);
}
