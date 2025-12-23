import 'package:json_annotation/json_annotation.dart';
import 'package:snapcalls_app/features/auth/data/models/user_model.dart';

part 'group_model.g.dart';

@JsonSerializable()
class GroupModel {
  final int id;
  final String name;
  final String? description;
  @JsonKey(name: 'created_by')
  final int createdBy;
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;
  final List<UserModel>? members;

  GroupModel({
    required this.id,
    required this.name,
    this.description,
    required this.createdBy,
    this.createdAt,
    this.updatedAt,
    this.members,
  });

  factory GroupModel.fromJson(Map<String, dynamic> json) =>
      _$GroupModelFromJson(json);

  Map<String, dynamic> toJson() => _$GroupModelToJson(this);
}

