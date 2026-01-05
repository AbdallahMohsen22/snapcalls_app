import 'package:json_annotation/json_annotation.dart';

part 'add_group_request_body.g.dart';

@JsonSerializable()
class AddGroupRequestBody {
  final String name;
  final String description;

  AddGroupRequestBody({
    required this.name,
    required this.description,
  });

  factory AddGroupRequestBody.fromJson(Map<String, dynamic> json) =>
      _$AddGroupRequestBodyFromJson(json);

  Map<String, dynamic> toJson() => _$AddGroupRequestBodyToJson(this);
}

