import 'package:json_annotation/json_annotation.dart';

part 'plan_model.g.dart';

@JsonSerializable()
class PlanModel {
  final int id;
  final String name;
  final String price;
  @JsonKey(name: 'duration_days')
  final int durationDays;
  @JsonKey(name: 'call_balance')
  final int? callBalance;
  @JsonKey(name: 'group_call_balance')
  final int? groupCallBalance;
  final List<String>? features;
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  PlanModel({
    required this.id,
    required this.name,
    required this.price,
    required this.durationDays,
    this.callBalance,
    this.groupCallBalance,
    this.features,
    this.createdAt,
    this.updatedAt,
  });

  factory PlanModel.fromJson(Map<String, dynamic> json) =>
      _$PlanModelFromJson(json);

  Map<String, dynamic> toJson() => _$PlanModelToJson(this);
}
