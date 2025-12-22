// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_contact_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddContactResponseModel _$AddContactResponseModelFromJson(
        Map<String, dynamic> json) =>
    AddContactResponseModel(
      userId: (json['user_id'] as num).toInt(),
      phone: json['phone'] as String,
      name: json['name'] as String,
      email: json['email'] as String?,
      notes: json['notes'] as String?,
      categoryId: json['category_id'] as String,
      isInternal: json['is_internal'] as bool,
      avatar: json['avatar'] as String?,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
      id: (json['id'] as num).toInt(),
    );

Map<String, dynamic> _$AddContactResponseModelToJson(
        AddContactResponseModel instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'phone': instance.phone,
      'name': instance.name,
      'email': instance.email,
      'notes': instance.notes,
      'category_id': instance.categoryId,
      'is_internal': instance.isInternal,
      'avatar': instance.avatar,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'id': instance.id,
    };
