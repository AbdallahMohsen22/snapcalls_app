// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unit_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UnitModel _$UnitModelFromJson(Map<String, dynamic> json) => UnitModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : UnitDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UnitModelToJson(UnitModel instance) {
  final val = <String, dynamic>{
    'page': instance.page,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('product_type_id', instance.productTypeId);
  val['category_id'] = instance.categoryId;
  return val;
}

UnitDataModel _$UnitDataModelFromJson(Map<String, dynamic> json) =>
    UnitDataModel(
      unitDetails: (json['data'] as List<dynamic>?)
          ?.map((e) => UnitDetailsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$UnitDataModelToJson(UnitDataModel instance) =>
    <String, dynamic>{};

UnitDetailsModel _$UnitDetailsModelFromJson(Map<String, dynamic> json) =>
    UnitDetailsModel(
      id: json['id'] as num?,
      name: json['name'] as String?,
      productTypeId: json['product_type_id'] as num?,
      ownershipTypeId: json['ownership_type_id'] as num?,
      price: json['price'] as String?,
      area: json['area'] as num?,
      regionId: json['region_id'] as num?,
      location: json['location'] == null
          ? null
          : LocationModel.fromJson(json['location'] as Map<String, dynamic>),
      phone: json['phone'] as String?,
      status: json['status'] as num?,
      videoUrl: json['video_url'] as String?,
      ownerId: json['owner_id'] as num?,
      categoryId: json['category_id'] as num?,
      description: json['description'] as String?,
      reviewsAvgRating: json['reviews_avg_rating'] as String?,
      isFavorite: json['is_favorite'] as bool?,
      isDistinct: json['is_distinct'] as num?,
      images: (json['images'] as List<dynamic>?)
          ?.map((e) => ImageModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      owner: json['owner'] == null
          ? null
          : OwnerModel.fromJson(json['owner'] as Map<String, dynamic>),
      reviews: (json['reviews'] as List<dynamic>?)
          ?.map((e) => ReviewsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      category: json['category'] == null
          ? null
          : CategoryModel.fromJson(json['category'] as Map<String, dynamic>),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$UnitDetailsModelToJson(UnitDetailsModel instance) =>
    <String, dynamic>{};

ImageModel _$ImageModelFromJson(Map<String, dynamic> json) => ImageModel(
      id: json['id'] as num?,
      path: json['path'] as String?,
      productId: json['product_id'] as num?,
    );

Map<String, dynamic> _$ImageModelToJson(ImageModel instance) =>
    <String, dynamic>{};

LocationModel _$LocationModelFromJson(Map<String, dynamic> json) =>
    LocationModel(
      lat: json['lat'] as String?,
      long: json['long'] as String?,
    );

Map<String, dynamic> _$LocationModelToJson(LocationModel instance) =>
    <String, dynamic>{};

OwnerModel _$OwnerModelFromJson(Map<String, dynamic> json) => OwnerModel(
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      phone: json['phone'] as String?,
      id: json['id'] as num?,
    );

Map<String, dynamic> _$OwnerModelToJson(OwnerModel instance) =>
    <String, dynamic>{};

CategoryModel _$CategoryModelFromJson(Map<String, dynamic> json) =>
    CategoryModel(
      id: json['id'] as num?,
      nameEn: json['name_en'] as String?,
      nameAr: json['name_ar'] as String?,
    );

Map<String, dynamic> _$CategoryModelToJson(CategoryModel instance) =>
    <String, dynamic>{};
