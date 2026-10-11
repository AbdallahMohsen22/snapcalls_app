// ignore_for_file: annotate_overrides, overridden_fields

import 'package:snapcalls_app/core/core.dart';
import 'package:json_annotation/json_annotation.dart';

part 'unit_model.g.dart';

@JsonSerializable()
class UnitModel extends UnitEntity {
  const UnitModel({
    this.page,
    this.productTypeId,
    this.categoryId,
    this.success,
    this.message,
    this.data,
  });

  factory UnitModel.fromJson(Map<String, dynamic> json) =>
      _$UnitModelFromJson(json);
  @JsonKey(name: "page", includeFromJson: false, includeToJson: true)
  final num? page;
  @JsonKey(
    name: "product_type_id",
    includeFromJson: false,
    includeToJson: true,
    includeIfNull: false,
  )
  final num? productTypeId;
  @JsonKey(name: "category_id", includeFromJson: false, includeToJson: true)
  final num? categoryId;
  @JsonKey(name: "success", includeFromJson: true, includeToJson: false)
  final bool? success;
  @JsonKey(name: "message", includeFromJson: true, includeToJson: false)
  final String? message;
  @JsonKey(name: "data", includeFromJson: true, includeToJson: false)
  final UnitDataModel? data;

  Map<String, dynamic> toJson() => _$UnitModelToJson(this);
}

@JsonSerializable()
class UnitDataModel extends UnitDataEntity {
  const UnitDataModel({this.unitDetails});

  factory UnitDataModel.fromJson(Map<String, dynamic> json) =>
      _$UnitDataModelFromJson(json);
  @JsonKey(name: "data", includeFromJson: true, includeToJson: false)
  final List<UnitDetailsModel>? unitDetails;

  Map<String, dynamic> toJson() => _$UnitDataModelToJson(this);
}

@JsonSerializable()
class UnitDetailsModel extends UnitDetailsEntity {
  const UnitDetailsModel({
    this.id,
    this.name,
    this.productTypeId,
    this.ownershipTypeId,
    this.price,
    this.area,
    this.regionId,
    this.location,
    this.phone,
    this.status,
    this.videoUrl,
    this.ownerId,
    this.categoryId,
    this.description,
    this.reviewsAvgRating,
    this.isFavorite,
    this.isDistinct,
    this.images,
    this.owner,
    this.reviews,
    this.category,
    this.createdAt,
    this.updatedAt,
  });

  factory UnitDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$UnitDetailsModelFromJson(json);
  @JsonKey(name: "id", includeFromJson: true, includeToJson: false)
  final num? id;
  @JsonKey(name: "name", includeFromJson: true, includeToJson: false)
  final String? name;
  @JsonKey(name: "product_type_id", includeFromJson: true, includeToJson: false)
  final num? productTypeId;
  @JsonKey(
    name: "ownership_type_id",
    includeFromJson: true,
    includeToJson: false,
  )
  final num? ownershipTypeId;
  @JsonKey(name: "price", includeFromJson: true, includeToJson: false)
  final String? price;
  @JsonKey(name: "area", includeFromJson: true, includeToJson: false)
  final num? area;
  @JsonKey(name: "region_id", includeFromJson: true, includeToJson: false)
  final num? regionId;
  @JsonKey(name: "location", includeFromJson: true, includeToJson: false)
  final LocationModel? location;
  @JsonKey(name: "phone", includeFromJson: true, includeToJson: false)
  final String? phone;
  @JsonKey(name: "status", includeFromJson: true, includeToJson: false)
  final num? status;
  @JsonKey(name: "video_url", includeFromJson: true, includeToJson: false)
  final String? videoUrl;
  @JsonKey(name: "owner_id", includeFromJson: true, includeToJson: false)
  final num? ownerId;
  @JsonKey(name: "category_id", includeFromJson: true, includeToJson: false)
  final num? categoryId;
  @JsonKey(name: "description", includeFromJson: true, includeToJson: false)
  final String? description;
  @JsonKey(
    name: "reviews_avg_rating",
    includeFromJson: true,
    includeToJson: false,
  )
  final String? reviewsAvgRating;
  @JsonKey(name: "is_favorite", includeFromJson: true, includeToJson: false)
  final bool? isFavorite;
  @JsonKey(name: "is_distinct", includeFromJson: true, includeToJson: false)
  final num? isDistinct;
  @JsonKey(name: "images", includeFromJson: true, includeToJson: false)
  final List<ImageModel>? images;
  @JsonKey(name: "owner", includeFromJson: true, includeToJson: false)
  final OwnerModel? owner;
  @JsonKey(name: "reviews", includeFromJson: true, includeToJson: false)
  final List<ReviewsModel>? reviews;
  @JsonKey(name: "category", includeFromJson: true, includeToJson: false)
  final CategoryModel? category;
  @JsonKey(name: "created_at", includeFromJson: true, includeToJson: false)
  final DateTime? createdAt;
  @JsonKey(name: "updated_at", includeFromJson: true, includeToJson: false)
  final DateTime? updatedAt;

  Map<String, dynamic> toJson() => _$UnitDetailsModelToJson(this);
}

@JsonSerializable()
class ImageModel extends ImageEntity {
  const ImageModel({this.id, this.path, this.productId});

  factory ImageModel.fromJson(Map<String, dynamic> json) =>
      _$ImageModelFromJson(json);
  @JsonKey(name: "id", includeFromJson: true, includeToJson: false)
  final num? id;
  @JsonKey(name: "path", includeFromJson: true, includeToJson: false)
  final String? path;
  @JsonKey(name: "product_id", includeFromJson: true, includeToJson: false)
  final num? productId;

  Map<String, dynamic> toJson() => _$ImageModelToJson(this);
}

@JsonSerializable()
class LocationModel extends LocationEntity {
  const LocationModel({this.lat, this.long});

  factory LocationModel.fromJson(Map<String, dynamic> json) =>
      _$LocationModelFromJson(json);
  @JsonKey(name: "lat", includeFromJson: true, includeToJson: false)
  final String? lat;
  @JsonKey(name: "long", includeFromJson: true, includeToJson: false)
  final String? long;

  Map<String, dynamic> toJson() => _$LocationModelToJson(this);
}

@JsonSerializable()
class OwnerModel extends OwnerEntity {
  const OwnerModel({this.firstName, this.lastName, this.phone, this.id});

  factory OwnerModel.fromJson(Map<String, dynamic> json) =>
      _$OwnerModelFromJson(json);
  @JsonKey(name: "first_name", includeFromJson: true, includeToJson: false)
  final String? firstName;
  @JsonKey(name: "last_name", includeFromJson: true, includeToJson: false)
  final String? lastName;
  @JsonKey(name: "phone", includeFromJson: true, includeToJson: false)
  final String? phone;
  @JsonKey(name: "id", includeFromJson: true, includeToJson: false)
  final num? id;

  Map<String, dynamic> toJson() => _$OwnerModelToJson(this);
}

@JsonSerializable()
class CategoryModel extends CategoryEntity {
  const CategoryModel({this.id, this.nameEn, this.nameAr});

  factory CategoryModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryModelFromJson(json);
  @JsonKey(name: "id", includeFromJson: true, includeToJson: false)
  final num? id;
  @JsonKey(name: "name_en", includeFromJson: true, includeToJson: false)
  final String? nameEn;
  @JsonKey(name: "name_ar", includeFromJson: true, includeToJson: false)
  final String? nameAr;

  Map<String, dynamic> toJson() => _$CategoryModelToJson(this);
}
