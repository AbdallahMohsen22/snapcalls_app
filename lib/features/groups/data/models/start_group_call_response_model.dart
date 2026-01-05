import 'package:json_annotation/json_annotation.dart';
import 'package:snapcalls_app/features/groups/data/models/group_call_model.dart';

part 'start_group_call_response_model.g.dart';

@JsonSerializable()
class StartGroupCallResponseModel {
  final String? role;
  final GroupCallModel? groupCall;
  final String? agoraToken;

  StartGroupCallResponseModel({
    this.role,
    this.groupCall,
    this.agoraToken,
  });

  factory StartGroupCallResponseModel.fromJson(Map<String, dynamic> json) =>
      _$StartGroupCallResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$StartGroupCallResponseModelToJson(this);
}
