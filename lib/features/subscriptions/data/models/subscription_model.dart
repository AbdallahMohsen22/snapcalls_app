import 'package:json_annotation/json_annotation.dart';
import 'package:snapcalls_app/features/subscriptions/data/models/plan_model.dart';

part 'subscription_model.g.dart';

@JsonSerializable()
class SubscriptionModel {
  final int id;
  @JsonKey(name: 'user_id')
  final int userId;
  @JsonKey(name: 'plan_id')
  final int planId;
  @JsonKey(name: 'payment_method')
  final String paymentMethod;
  @JsonKey(name: 'started_at')
  final DateTime? startedAt;
  @JsonKey(name: 'expires_at')
  final DateTime? expiresAt;
  final String status;
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;
  final PlanModel? plan;

  SubscriptionModel({
    required this.id,
    required this.userId,
    required this.planId,
    required this.paymentMethod,
    this.startedAt,
    this.expiresAt,
    required this.status,
    this.createdAt,
    this.updatedAt,
    this.plan,
  });

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$SubscriptionModelToJson(this);
}

