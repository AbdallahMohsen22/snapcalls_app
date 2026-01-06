import 'package:json_annotation/json_annotation.dart';

part 'send_message_request_body.g.dart';

@JsonSerializable()
class SendMessageRequestBody {
  final String message;

  SendMessageRequestBody({
    required this.message,
  });

  factory SendMessageRequestBody.fromJson(Map<String, dynamic> json) =>
      _$SendMessageRequestBodyFromJson(json);
  Map<String, dynamic> toJson() => _$SendMessageRequestBodyToJson(this);
}
