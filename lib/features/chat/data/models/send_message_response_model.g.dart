// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_message_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendMessageResponseModel _$SendMessageResponseModelFromJson(
  Map<String, dynamic> json,
) => SendMessageResponseModel(
  status: json['status'] as String,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : MessageModel.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SendMessageResponseModelToJson(
  SendMessageResponseModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};
