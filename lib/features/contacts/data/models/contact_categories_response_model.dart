import 'package:json_annotation/json_annotation.dart';

part 'contact_categories_response_model.g.dart';

@JsonSerializable()
class ContactCategoriesResponseModel {
  final int id;
  @JsonKey(name: 'user_id')
  final int? userId;
  final String? name;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  const ContactCategoriesResponseModel({
    required this.id,
    this.userId,
    this.name,
    this.createdAt,
    this.updatedAt,
  });

  factory ContactCategoriesResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ContactCategoriesResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ContactCategoriesResponseModelToJson(this);
}
