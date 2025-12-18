import 'package:json_annotation/json_annotation.dart';

part 'login_request_body.g.dart';

@JsonSerializable()
class LoginRequestBody {
  final String phone;
  final String password;

  @JsonKey(name: 'fcm_token')
  final String? fcmToken;

  const LoginRequestBody({
    required this.phone,
    required this.password,
    this.fcmToken,
  });

  factory LoginRequestBody.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestBodyFromJson(json);

  Map<String, dynamic> toJson() =>
      _$LoginRequestBodyToJson(this);
}
