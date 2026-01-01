import 'package:json_annotation/json_annotation.dart';

part 'unread_count_response_model.g.dart';

@JsonSerializable()
class UnreadCountResponseModel {
  final String? status;
  final UnreadCountDataModel? data;

  UnreadCountResponseModel({
    this.status,
    this.data,
  });

  factory UnreadCountResponseModel.fromJson(Map<String, dynamic> json) =>
      _$UnreadCountResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$UnreadCountResponseModelToJson(this);
}

@JsonSerializable()
class UnreadCountDataModel {
  @JsonKey(name: 'unread_count', defaultValue: 0)
  final int unreadCount;

  UnreadCountDataModel({required this.unreadCount});

  factory UnreadCountDataModel.fromJson(Map<String, dynamic> json) =>
      _$UnreadCountDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$UnreadCountDataModelToJson(this);
}
