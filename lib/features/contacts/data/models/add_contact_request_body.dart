import 'package:json_annotation/json_annotation.dart';

part 'add_contact_request_body.g.dart';

@JsonSerializable()
class AddContactRequestBody {
  final String name;

  @JsonKey(name: 'category_id')
  final String categoryId;

  final String phone;
  final String email;
  final String notes;
  final String avatar;

  const AddContactRequestBody({
    required this.name,
    required this.categoryId,
    required this.phone,
    required this.email,
    required this.notes,
    required this.avatar,
  });

  factory AddContactRequestBody.fromJson(Map<String, dynamic> json) =>
      _$AddContactRequestBodyFromJson(json);

  Map<String, dynamic> toJson() =>
      _$AddContactRequestBodyToJson(this);
}
