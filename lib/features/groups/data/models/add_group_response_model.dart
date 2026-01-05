import 'package:json_annotation/json_annotation.dart';

part 'add_group_response_model.g.dart';

@JsonSerializable()
class AddGroupResponseModel {
  @JsonKey(name: 'owner_id')
  final int? ownerId;

  final String? name;
  final String? description;

  @JsonKey(name: 'created_at')
  final DateTime? createdAt;

  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  final int? id;

  AddGroupResponseModel({
    this.ownerId,
    this.name,
    this.description,
    this.createdAt,
    this.updatedAt,
    this.id,
  });

  factory AddGroupResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AddGroupResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$AddGroupResponseModelToJson(this);
}
