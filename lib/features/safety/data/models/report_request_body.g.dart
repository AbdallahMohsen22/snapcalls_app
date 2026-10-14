// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReportRequestBody _$ReportRequestBodyFromJson(Map<String, dynamic> json) =>
    ReportRequestBody(
      reportedUserId: (json['reported_user_id'] as num).toInt(),
      reason: json['reason'] as String,
      details: json['details'] as String?,
      messageId: (json['message_id'] as num?)?.toInt(),
      chatId: (json['chat_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ReportRequestBodyToJson(ReportRequestBody instance) =>
    <String, dynamic>{
      'reported_user_id': instance.reportedUserId,
      'reason': instance.reason,
      'details': ?instance.details,
      'message_id': ?instance.messageId,
      'chat_id': ?instance.chatId,
    };
