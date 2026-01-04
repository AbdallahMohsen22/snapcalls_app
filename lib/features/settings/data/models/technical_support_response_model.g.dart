// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'technical_support_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TechnicalSupportResponseModel _$TechnicalSupportResponseModelFromJson(
  Map<String, dynamic> json,
) => TechnicalSupportResponseModel(
  status: json['status'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : TechnicalSupportData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$TechnicalSupportResponseModelToJson(
  TechnicalSupportResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

TechnicalSupportData _$TechnicalSupportDataFromJson(
  Map<String, dynamic> json,
) => TechnicalSupportData(
  supportPhone: json['support_phone'] as String?,
  supportEmail: json['support_email'] as String?,
  supportAddress: json['support_address'] as String?,
);

Map<String, dynamic> _$TechnicalSupportDataToJson(
  TechnicalSupportData instance,
) => <String, dynamic>{
  'support_phone': instance.supportPhone,
  'support_email': instance.supportEmail,
  'support_address': instance.supportAddress,
};
