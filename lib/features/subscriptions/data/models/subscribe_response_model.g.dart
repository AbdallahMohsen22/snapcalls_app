// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscribe_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubscribeResponseModel _$SubscribeResponseModelFromJson(
  Map<String, dynamic> json,
) => SubscribeResponseModel(
  message: json['message'] as String,
  subscription: SubscriptionModel.fromJson(
    json['subscription'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$SubscribeResponseModelToJson(
  SubscribeResponseModel instance,
) => <String, dynamic>{
  'message': instance.message,
  'subscription': instance.subscription,
};
