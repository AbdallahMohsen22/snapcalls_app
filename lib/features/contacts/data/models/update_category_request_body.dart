import 'package:json_annotation/json_annotation.dart';

part 'update_category_request_body.g.dart';

@JsonSerializable()
class UpdateCategoryRequestBody {
  final String name;

  UpdateCategoryRequestBody({
    required this.name,
  });

  factory UpdateCategoryRequestBody.fromJson(Map<String, dynamic> json) =>
      _$UpdateCategoryRequestBodyFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateCategoryRequestBodyToJson(this);
}

