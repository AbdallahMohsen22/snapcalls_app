import 'package:json_annotation/json_annotation.dart';

part 'add_contact_response_model.g.dart';

@JsonSerializable()
class AddContactResponseModel {
  @JsonKey(name: 'user_id')
  final int userId;

  final String phone;
  final String name;
  final String? email;
  final String? notes;

  @JsonKey(name: 'category_id')
  final String categoryId;

  @JsonKey(name: 'is_internal')
  final bool isInternal;

  final String? avatar;

  @JsonKey(name: 'created_at')
  final String createdAt;

  @JsonKey(name: 'updated_at')
  final String updatedAt;

  final int id;

  const AddContactResponseModel({
    required this.userId,
    required this.phone,
    required this.name,
    this.email,
    this.notes,
    required this.categoryId,
    required this.isInternal,
    this.avatar,
    required this.createdAt,
    required this.updatedAt,
    required this.id,
  });

  factory AddContactResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AddContactResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$AddContactResponseModelToJson(this);
}
