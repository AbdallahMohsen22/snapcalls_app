// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_group_member_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddGroupMemberRequestBody _$AddGroupMemberRequestBodyFromJson(
        Map<String, dynamic> json) =>
    AddGroupMemberRequestBody(
      userId: (json['user_id'] as num).toInt(),
    );

Map<String, dynamic> _$AddGroupMemberRequestBodyToJson(
        AddGroupMemberRequestBody instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
    };
