import 'package:json_annotation/json_annotation.dart';

part 'update_fcm_token_request_body.g.dart';

@JsonSerializable()
class UpdateFCMTokenRequestBody {
  @JsonKey(name: 'fcm_token')
  final String fcmToken;

  const UpdateFCMTokenRequestBody({
    required this.fcmToken,
  });

  factory UpdateFCMTokenRequestBody.fromJson(Map<String, dynamic> json) =>
      _$UpdateFCMTokenRequestBodyFromJson(json);

  Map<String, dynamic> toJson() =>
      _$UpdateFCMTokenRequestBodyToJson(this);
}
