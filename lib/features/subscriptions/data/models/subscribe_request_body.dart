import 'package:json_annotation/json_annotation.dart';

part 'subscribe_request_body.g.dart';

@JsonSerializable()
class SubscribeRequestBody {
  @JsonKey(name: 'plan_id')
  final int planId;
  @JsonKey(name: 'payment_method')
  final String paymentMethod;

  SubscribeRequestBody({
    required this.planId,
    required this.paymentMethod,
  });

  factory SubscribeRequestBody.fromJson(Map<String, dynamic> json) =>
      _$SubscribeRequestBodyFromJson(json);

  Map<String, dynamic> toJson() => _$SubscribeRequestBodyToJson(this);
}

