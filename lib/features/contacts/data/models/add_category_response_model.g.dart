// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_category_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddCategoryResponseModel _$AddCategoryResponseModelFromJson(
        Map<String, dynamic> json) =>
    AddCategoryResponseModel(
      userId: (json['user_id'] as num).toInt(),
      id: (json['id'] as num).toInt(),
      name: json['name'] as String?,
      updatedAt: json['updated_at'] as String?,
      createdAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$AddCategoryResponseModelToJson(
        AddCategoryResponseModel instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'name': instance.name,
      'updated_at': instance.updatedAt,
      'created_at': instance.createdAt,
      'id': instance.id,
    };
