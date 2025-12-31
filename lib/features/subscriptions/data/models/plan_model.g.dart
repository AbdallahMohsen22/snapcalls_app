// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlanModel _$PlanModelFromJson(Map<String, dynamic> json) => PlanModel(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  price: json['price'] as String,
  durationDays: (json['duration_days'] as num).toInt(),
  callBalance: (json['call_balance'] as num?)?.toInt(),
  groupCallBalance: (json['group_call_balance'] as num?)?.toInt(),
  features: (json['features'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  updatedAt: json['updated_at'] == null
      ? null
      : DateTime.parse(json['updated_at'] as String),
);

Map<String, dynamic> _$PlanModelToJson(PlanModel instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'price': instance.price,
  'duration_days': instance.durationDays,
  'call_balance': instance.callBalance,
  'group_call_balance': instance.groupCallBalance,
  'features': instance.features,
  'created_at': instance.createdAt?.toIso8601String(),
  'updated_at': instance.updatedAt?.toIso8601String(),
};
