// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_groups_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllGroupsResponseModel _$GetAllGroupsResponseModelFromJson(
        Map<String, dynamic> json) =>
    GetAllGroupsResponseModel(
      data: (json['data'] as List<dynamic>)
          .map((e) => GroupModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetAllGroupsResponseModelToJson(
        GetAllGroupsResponseModel instance) =>
    <String, dynamic>{
      'data': instance.data,
    };
