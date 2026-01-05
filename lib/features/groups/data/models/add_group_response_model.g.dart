// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_group_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddGroupResponseModel _$AddGroupResponseModelFromJson(
  Map<String, dynamic> json,
) => AddGroupResponseModel(
  ownerId: (json['owner_id'] as num?)?.toInt(),
  name: json['name'] as String?,
  description: json['description'] as String?,
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  updatedAt: json['updated_at'] == null
      ? null
      : DateTime.parse(json['updated_at'] as String),
  id: (json['id'] as num?)?.toInt(),
);

Map<String, dynamic> _$AddGroupResponseModelToJson(
  AddGroupResponseModel instance,
) => <String, dynamic>{
  'owner_id': instance.ownerId,
  'name': instance.name,
  'description': instance.description,
  'created_at': instance.createdAt?.toIso8601String(),
  'updated_at': instance.updatedAt?.toIso8601String(),
  'id': instance.id,
};
