import 'package:json_annotation/json_annotation.dart';

part 'create_chat_request_body.g.dart';

@JsonSerializable()
class CreateChatRequestBody {
  final String type;
  @JsonKey(name: 'participant_ids')
  final List<int> participantIds;
  final String? description;

  CreateChatRequestBody({
    required this.type,
    required this.participantIds,
    this.description,
  });

  factory CreateChatRequestBody.fromJson(Map<String, dynamic> json) =>
      _$CreateChatRequestBodyFromJson(json);
  Map<String, dynamic> toJson() => _$CreateChatRequestBodyToJson(this);
}
