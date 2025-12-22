// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_contact_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddContactRequestBody _$AddContactRequestBodyFromJson(
        Map<String, dynamic> json) =>
    AddContactRequestBody(
      name: json['name'] as String,
      categoryId: json['category_id'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String,
      notes: json['notes'] as String,
      avatar: json['avatar'] as String,
    );

Map<String, dynamic> _$AddContactRequestBodyToJson(
        AddContactRequestBody instance) =>
    <String, dynamic>{
      'name': instance.name,
      'category_id': instance.categoryId,
      'phone': instance.phone,
      'email': instance.email,
      'notes': instance.notes,
      'avatar': instance.avatar,
    };
