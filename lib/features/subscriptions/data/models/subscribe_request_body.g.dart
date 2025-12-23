// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscribe_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubscribeRequestBody _$SubscribeRequestBodyFromJson(
        Map<String, dynamic> json) =>
    SubscribeRequestBody(
      planId: (json['plan_id'] as num).toInt(),
      paymentMethod: json['payment_method'] as String,
    );

Map<String, dynamic> _$SubscribeRequestBodyToJson(
        SubscribeRequestBody instance) =>
    <String, dynamic>{
      'plan_id': instance.planId,
      'payment_method': instance.paymentMethod,
    };
