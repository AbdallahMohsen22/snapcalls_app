import 'package:json_annotation/json_annotation.dart';
import 'message_model.dart';

part 'messages_response_model.g.dart';

@JsonSerializable()
class MessagesResponseModel {
  final String status;
  final MessagesData? data;

  MessagesResponseModel({
    required this.status,
    this.data,
  });

  factory MessagesResponseModel.fromJson(Map<String, dynamic> json) =>
      _$MessagesResponseModelFromJson(json);
  Map<String, dynamic> toJson() => _$MessagesResponseModelToJson(this);
}

@JsonSerializable()
class MessagesData {
  @JsonKey(name: 'current_page')
  final int? currentPage;
  final List<MessageModel>? data;
  @JsonKey(name: 'first_page_url')
  final String? firstPageUrl;
  final int? from;
  @JsonKey(name: 'last_page')
  final int? lastPage;
  @JsonKey(name: 'last_page_url')
  final String? lastPageUrl;
  @JsonKey(name: 'per_page')
  final int? perPage;
  @JsonKey(name: 'prev_page_url')
  final String? prevPageUrl;
  @JsonKey(name: 'next_page_url')
  final String? nextPageUrl;
  final String? path;
  final int? to;
  final int? total;

  MessagesData({
    this.currentPage,
    this.data,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    this.perPage,
    this.prevPageUrl,
    this.nextPageUrl,
    this.path,
    this.to,
    this.total,
  });

  factory MessagesData.fromJson(Map<String, dynamic> json) =>
      _$MessagesDataFromJson(json);
  Map<String, dynamic> toJson() => _$MessagesDataToJson(this);
}
