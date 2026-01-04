// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'privacy_policy_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PrivacyPolicyResponseModel _$PrivacyPolicyResponseModelFromJson(
  Map<String, dynamic> json,
) => PrivacyPolicyResponseModel(
  status: json['status'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : PrivacyPolicyData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PrivacyPolicyResponseModelToJson(
  PrivacyPolicyResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

PrivacyPolicyData _$PrivacyPolicyDataFromJson(Map<String, dynamic> json) =>
    PrivacyPolicyData(
      id: (json['id'] as num?)?.toInt(),
      contentAr: json['content_ar'] as String?,
      contentEn: json['content_en'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$PrivacyPolicyDataToJson(PrivacyPolicyData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'content_ar': instance.contentAr,
      'content_en': instance.contentEn,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
