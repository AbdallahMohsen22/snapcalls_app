import 'package:json_annotation/json_annotation.dart';

part 'add_category_response_model.g.dart';

@JsonSerializable()
class AddCategoryResponseModel {
  @JsonKey(name: 'user_id')
  final int userId;
  final String? name;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  final int id;

  const AddCategoryResponseModel({
    required this.userId,
    required this.id,
    this.name,
    this.updatedAt,
    this.createdAt,
  });

  factory AddCategoryResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AddCategoryResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$AddCategoryResponseModelToJson(this);
}
