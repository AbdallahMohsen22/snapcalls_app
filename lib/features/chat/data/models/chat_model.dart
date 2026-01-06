import 'package:json_annotation/json_annotation.dart';
import 'package:snapcalls_app/features/auth/data/models/user_model.dart';

part 'chat_model.g.dart';

@JsonSerializable()
class ChatModel {
  final int id;
  final String? name;
  final String? description;
  final String? type;
  @JsonKey(name: 'created_by')
  final int? createdBy;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  final List<ParticipantModel>? participants;

  ChatModel({
    required this.id,
    this.name,
    this.description,
    this.type,
    this.createdBy,
    this.updatedAt,
    this.createdAt,
    this.participants,
  });

  factory ChatModel.fromJson(Map<String, dynamic> json) =>
      _$ChatModelFromJson(json);
  Map<String, dynamic> toJson() => _$ChatModelToJson(this);
}

@JsonSerializable()
class ParticipantModel {
  final int id;
  @JsonKey(name: 'chat_id')
  final int chatId;
  @JsonKey(name: 'user_id')
  final int userId;
  final String role;
  @JsonKey(name: 'joined_at')
  final String? joinedAt;
  @JsonKey(name: 'last_read_at')
  final String? lastReadAt;
  @JsonKey(name: 'is_muted')
  final bool? isMuted;
  @JsonKey(name: 'is_archived')
  final bool? isArchived;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  final UserModel? user;

  ParticipantModel({
    required this.id,
    required this.chatId,
    required this.userId,
    required this.role,
    this.joinedAt,
    this.lastReadAt,
    this.isMuted,
    this.isArchived,
    this.createdAt,
    this.updatedAt,
    this.user,
  });

  factory ParticipantModel.fromJson(Map<String, dynamic> json) =>
      _$ParticipantModelFromJson(json);
  Map<String, dynamic> toJson() => _$ParticipantModelToJson(this);
}
