import 'package:json_annotation/json_annotation.dart';

part 'plan_model.g.dart';

@JsonSerializable()
class PlanModel {
  final int id;
  final String name;
  final String? description;
  final double price;
  @JsonKey(name: 'duration_days')
  final int durationDays;
  @JsonKey(name: 'max_calls')
  final int? maxCalls;
  @JsonKey(name: 'max_duration_minutes')
  final int? maxDurationMinutes;
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  PlanModel({
    required this.id,
    required this.name,
    this.description,
    required this.price,
    required this.durationDays,
    this.maxCalls,
    this.maxDurationMinutes,
    this.createdAt,
    this.updatedAt,
  });

  factory PlanModel.fromJson(Map<String, dynamic> json) =>
      _$PlanModelFromJson(json);

  Map<String, dynamic> toJson() => _$PlanModelToJson(this);
}

