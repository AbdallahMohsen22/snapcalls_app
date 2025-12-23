import 'package:json_annotation/json_annotation.dart';
import 'package:snapcalls_app/features/subscriptions/data/models/plan_model.dart';

part 'get_all_plans_response_model.g.dart';

@JsonSerializable()
class GetAllPlansResponseModel {
  final List<PlanModel> data;

  GetAllPlansResponseModel({
    required this.data,
  });

  factory GetAllPlansResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllPlansResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllPlansResponseModelToJson(this);
}

