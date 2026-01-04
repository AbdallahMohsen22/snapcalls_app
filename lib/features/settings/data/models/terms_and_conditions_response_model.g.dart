// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'terms_and_conditions_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TermsAndConditionsResponseModel _$TermsAndConditionsResponseModelFromJson(
  Map<String, dynamic> json,
) => TermsAndConditionsResponseModel(
  status: json['status'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : TermsAndConditionsData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$TermsAndConditionsResponseModelToJson(
  TermsAndConditionsResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

TermsAndConditionsData _$TermsAndConditionsDataFromJson(
  Map<String, dynamic> json,
) => TermsAndConditionsData(
  id: (json['id'] as num?)?.toInt(),
  contentAr: json['content_ar'] as String?,
  contentEn: json['content_en'] as String?,
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
);

Map<String, dynamic> _$TermsAndConditionsDataToJson(
  TermsAndConditionsData instance,
) => <String, dynamic>{
  'id': instance.id,
  'content_ar': instance.contentAr,
  'content_en': instance.contentEn,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
};
