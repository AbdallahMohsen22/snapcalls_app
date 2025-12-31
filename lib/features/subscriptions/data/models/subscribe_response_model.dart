import 'package:json_annotation/json_annotation.dart';
import 'package:snapcalls_app/features/subscriptions/data/models/subscription_model.dart';

part 'subscribe_response_model.g.dart';

@JsonSerializable()
class SubscribeResponseModel {
  final String message;
  final SubscriptionModel subscription;

  SubscribeResponseModel({
    required this.message,
    required this.subscription,
  });

  factory SubscribeResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SubscribeResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$SubscribeResponseModelToJson(this);
}
