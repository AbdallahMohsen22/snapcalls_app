// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'about_us_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AboutUsResponseModel _$AboutUsResponseModelFromJson(
  Map<String, dynamic> json,
) => AboutUsResponseModel(
  status: json['status'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : AboutUsData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AboutUsResponseModelToJson(
  AboutUsResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

AboutUsData _$AboutUsDataFromJson(Map<String, dynamic> json) => AboutUsData(
  id: (json['id'] as num?)?.toInt(),
  footerTextAr: json['footer_text_ar'] as String?,
  footerTextEn: json['footer_text_en'] as String?,
  goalsImage: json['goals_image'] as String?,
  goalsAr: json['goals_ar'] as String?,
  goalsEn: json['goals_en'] as String?,
  ourMessageImage: json['our_message_image'] as String?,
  ourMessageAr: json['our_message_ar'] as String?,
  ourMessageEn: json['our_message_en'] as String?,
  ourVisionImage: json['our_vision_image'] as String?,
  ourVisionAr: json['our_vision_ar'] as String?,
  ourVisionEn: json['our_vision_en'] as String?,
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  updatedAt: json['updated_at'] == null
      ? null
      : DateTime.parse(json['updated_at'] as String),
);

Map<String, dynamic> _$AboutUsDataToJson(AboutUsData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'footer_text_ar': instance.footerTextAr,
      'footer_text_en': instance.footerTextEn,
      'goals_image': instance.goalsImage,
      'goals_ar': instance.goalsAr,
      'goals_en': instance.goalsEn,
      'our_message_image': instance.ourMessageImage,
      'our_message_ar': instance.ourMessageAr,
      'our_message_en': instance.ourMessageEn,
      'our_vision_image': instance.ourVisionImage,
      'our_vision_ar': instance.ourVisionAr,
      'our_vision_en': instance.ourVisionEn,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
