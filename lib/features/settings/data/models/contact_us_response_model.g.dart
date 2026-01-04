// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_us_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContactUsResponseModel _$ContactUsResponseModelFromJson(
  Map<String, dynamic> json,
) => ContactUsResponseModel(
  status: json['status'] as String?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : ContactUsData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ContactUsResponseModelToJson(
  ContactUsResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

ContactUsData _$ContactUsDataFromJson(Map<String, dynamic> json) =>
    ContactUsData(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      subject: json['subject'] as String?,
      message: json['message'] as String?,
      ipAddress: json['ip_address'] as String?,
      isRead: json['is_read'] as bool?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$ContactUsDataToJson(ContactUsData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'phone': instance.phone,
      'subject': instance.subject,
      'message': instance.message,
      'ip_address': instance.ipAddress,
      'is_read': instance.isRead,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
