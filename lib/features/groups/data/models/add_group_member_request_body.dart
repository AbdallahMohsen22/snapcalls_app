import 'package:json_annotation/json_annotation.dart';

part 'add_group_member_request_body.g.dart';

@JsonSerializable()
class AddGroupMemberRequestBody {
  @JsonKey(name: 'user_id')
  final int userId;

  AddGroupMemberRequestBody({
    required this.userId,
  });

  factory AddGroupMemberRequestBody.fromJson(Map<String, dynamic> json) =>
      _$AddGroupMemberRequestBodyFromJson(json);

  Map<String, dynamic> toJson() => _$AddGroupMemberRequestBodyToJson(this);
}

