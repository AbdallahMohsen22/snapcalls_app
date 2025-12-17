// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_categories_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContactCategoriesResponseModel _$ContactCategoriesResponseModelFromJson(
        Map<String, dynamic> json) =>
    ContactCategoriesResponseModel(
      id: (json['id'] as num).toInt(),
      userId: (json['user_id'] as num?)?.toInt(),
      name: json['name'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$ContactCategoriesResponseModelToJson(
        ContactCategoriesResponseModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'name': instance.name,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
