import 'package:json_annotation/json_annotation.dart';
import 'package:snapcalls_app/features/auth/data/models/user_model.dart';

part 'group_member_model.g.dart';

@JsonSerializable()
class GroupMemberModel {
  final int id;
  @JsonKey(name: 'group_id')
  final int groupId;
  @JsonKey(name: 'user_id')
  final int userId;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  final UserModel? user;

  GroupMemberModel({
    required this.id,
    required this.groupId,
    required this.userId,
    this.createdAt,
    this.updatedAt,
    this.user,
  });

  factory GroupMemberModel.fromJson(Map<String, dynamic> json) =>
      _$GroupMemberModelFromJson(json);

  Map<String, dynamic> toJson() => _$GroupMemberModelToJson(this);
}
