import 'package:json_annotation/json_annotation.dart';
import 'package:snapcalls_app/features/groups/data/models/group_model.dart';

part 'group_call_model.g.dart';

@JsonSerializable()
class GroupCallModel {
  final int id;
  @JsonKey(name: 'group_id')
  final int groupId;
  @JsonKey(name: 'initiator_id')
  final int initiatorId;
  @JsonKey(name: 'start_time')
  final DateTime? startTime;
  @JsonKey(name: 'end_time')
  final DateTime? endTime;
  @JsonKey(name: 'agora_channel')
  final String? agoraChannel;
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;
  final GroupModel? group;

  GroupCallModel({
    required this.id,
    required this.groupId,
    required this.initiatorId,
    this.startTime,
    this.endTime,
    this.agoraChannel,
    this.createdAt,
    this.updatedAt,
    this.group,
  });

  factory GroupCallModel.fromJson(Map<String, dynamic> json) =>
      _$GroupCallModelFromJson(json);

  Map<String, dynamic> toJson() => _$GroupCallModelToJson(this);
}
