import 'package:json_annotation/json_annotation.dart';
import 'package:snapcalls_app/features/groups/data/models/group_model.dart';

part 'get_all_groups_response_model.g.dart';

@JsonSerializable()
class GetAllGroupsResponseModel {
  final List<GroupModel> data;

  GetAllGroupsResponseModel({
    required this.data,
  });

  factory GetAllGroupsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllGroupsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllGroupsResponseModelToJson(this);
}

