// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_group_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddGroupRequestBody _$AddGroupRequestBodyFromJson(Map<String, dynamic> json) =>
    AddGroupRequestBody(
      name: json['name'] as String,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$AddGroupRequestBodyToJson(
        AddGroupRequestBody instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
    };
