// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_plans_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllPlansResponseModel _$GetAllPlansResponseModelFromJson(
        Map<String, dynamic> json) =>
    GetAllPlansResponseModel(
      data: (json['data'] as List<dynamic>)
          .map((e) => PlanModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetAllPlansResponseModelToJson(
        GetAllPlansResponseModel instance) =>
    <String, dynamic>{
      'data': instance.data,
    };
