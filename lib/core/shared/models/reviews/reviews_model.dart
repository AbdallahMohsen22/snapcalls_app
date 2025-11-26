//ignore_for_file: annotate_overrides, overridden_fields

import 'package:snapcalls_app/core/core.dart';
import 'package:json_annotation/json_annotation.dart';

part 'reviews_model.g.dart';

@JsonSerializable()
class ReviewsModel extends ReviewsEntity {

  const ReviewsModel({
    this.success,
    this.message,
    this.id,
    this.rating,
    this.review,
    this.userId,
    this.reviewableId,
    this.reviewableType,
    this.type,
    this.user,
    this.updatedAt,
  });

  factory ReviewsModel.fromJson(Map<String, dynamic> json) => _$ReviewsModelFromJson(json);
  @JsonKey(name: "success", includeFromJson: true, includeToJson: false)
  final bool? success;
  @JsonKey(name: "message", includeFromJson: true, includeToJson: false)
  final String? message;
  @JsonKey(name: "id", includeFromJson: true, includeToJson: false)
  final num? id;
  @JsonKey(name: "rating")
  final num? rating;
  @JsonKey(name: "review")
  final String? review;
  @JsonKey(name: "user_id", includeFromJson: true, includeToJson: false)
  final num? userId;
  @JsonKey(name: "reviewable_id")
  final num? reviewableId;
  @JsonKey(name: "reviewable_type", includeFromJson: true, includeToJson: false)
  final String? reviewableType;
  @JsonKey(name: "type", includeFromJson: false, includeToJson: true)
  final String? type;
  @JsonKey(name: "user", includeFromJson: true, includeToJson: false)
  final UserModel? user;
  @JsonKey(name: "updated_at", includeFromJson: true, includeToJson: false)
  final DateTime? updatedAt;

  Map<String, dynamic> toJson() => _$ReviewsModelToJson(this);
}

@JsonSerializable()
class UserModel extends UserEntity {

  const UserModel({
    this.id,
    this.firstName,
    this.lastName,
    this.avatar,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);
  @JsonKey(name: "id", includeFromJson: true, includeToJson: false)
  final num? id;
  @JsonKey(name: "first_name", includeFromJson: true, includeToJson: false)
  final String? firstName;
  @JsonKey(name: "last_name", includeFromJson: true, includeToJson: false)
  final String? lastName;
  @JsonKey(name: "avatar", includeFromJson: true, includeToJson: false)
  final String? avatar;

  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}