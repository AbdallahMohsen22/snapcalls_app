import 'package:json_annotation/json_annotation.dart';

part 'update_voip_token_request_body.g.dart';

@JsonSerializable()
class UpdateVoipTokenRequestBody {
  @JsonKey(name: 'voip_token')
  final String voipToken;

  const UpdateVoipTokenRequestBody({required this.voipToken});

  factory UpdateVoipTokenRequestBody.fromJson(Map<String, dynamic> json) =>
      _$UpdateVoipTokenRequestBodyFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateVoipTokenRequestBodyToJson(this);
}
