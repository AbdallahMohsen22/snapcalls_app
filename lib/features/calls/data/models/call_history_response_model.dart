import 'package:json_annotation/json_annotation.dart';
import 'package:snapcalls_app/features/calls/data/models/call_session_response_model.dart';

part 'call_history_response_model.g.dart';

@JsonSerializable()
class CallHistoryResponseModel {
  @JsonKey(name: 'current_page')
  final int currentPage;
  final List<CallSessionResponseModel> data;
  @JsonKey(name: 'first_page_url')
  final String firstPageUrl;
  final int? from;
  @JsonKey(name: 'last_page')
  final int lastPage;
  @JsonKey(name: 'last_page_url')
  final String lastPageUrl;
  final List<PaginationLinkModel> links;
  @JsonKey(name: 'next_page_url')
  final String? nextPageUrl;
  final String path;
  @JsonKey(name: 'per_page')
  final int perPage;
  @JsonKey(name: 'prev_page_url')
  final String? prevPageUrl;
  final int? to;
  final int total;

  CallHistoryResponseModel({
    required this.currentPage,
    required this.data,
    required this.firstPageUrl,
    this.from,
    required this.lastPage,
    required this.lastPageUrl,
    required this.links,
    this.nextPageUrl,
    required this.path,
    required this.perPage,
    this.prevPageUrl,
    this.to,
    required this.total,
  });

  factory CallHistoryResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CallHistoryResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$CallHistoryResponseModelToJson(this);
}

@JsonSerializable()
class PaginationLinkModel {
  final String? url;
  final String label;
  final bool active;

  PaginationLinkModel({
    this.url,
    required this.label,
    required this.active,
  });

  factory PaginationLinkModel.fromJson(Map<String, dynamic> json) =>
      _$PaginationLinkModelFromJson(json);

  Map<String, dynamic> toJson() => _$PaginationLinkModelToJson(this);
}

