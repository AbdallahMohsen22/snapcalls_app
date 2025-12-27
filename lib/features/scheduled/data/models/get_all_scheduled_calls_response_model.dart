import 'package:json_annotation/json_annotation.dart';
import 'package:snapcalls_app/features/auth/data/models/user_model.dart';

part 'get_all_scheduled_calls_response_model.g.dart';

@JsonSerializable()
class ScheduledCallsResponseWrapper {
  @JsonKey(name: 'accepted_calls')
  final GetAllScheduledCallsResponseModel acceptedCalls;

  ScheduledCallsResponseWrapper({required this.acceptedCalls});

  factory ScheduledCallsResponseWrapper.fromJson(Map<String, dynamic> json) =>
      _$ScheduledCallsResponseWrapperFromJson(json);

  Map<String, dynamic> toJson() => _$ScheduledCallsResponseWrapperToJson(this);
}

@JsonSerializable()
class GetAllScheduledCallsResponseModel {
  @JsonKey(name: 'current_page')
  final int? currentPage;
  final List<ScheduledCallModel>? data;
  @JsonKey(name: 'first_page_url')
  final String? firstPageUrl;
  final int? from;
  @JsonKey(name: 'last_page')
  final int? lastPage;
  @JsonKey(name: 'last_page_url')
  final String? lastPageUrl;
  final List<PaginationLinkModel>? links;
  @JsonKey(name: 'next_page_url')
  final String? nextPageUrl;
  final String? path;
  @JsonKey(name: 'per_page')
  final int? perPage;
  @JsonKey(name: 'prev_page_url')
  final String? prevPageUrl;
  final int? to;
  final int? total;

  GetAllScheduledCallsResponseModel({
    this.currentPage,
    this.data,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    this.links,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
  });

  factory GetAllScheduledCallsResponseModel.fromJson(
      Map<String, dynamic> json) =>
      _$GetAllScheduledCallsResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetAllScheduledCallsResponseModelToJson(this);
}


@JsonSerializable()
class ScheduledCallModel {
  final int id;
  @JsonKey(name: 'caller_id')
  final int callerId;
  @JsonKey(name: 'receiver_id')
  final int receiverId;
  @JsonKey(name: 'call_date_time')
  final DateTime? callDateTime;
  @JsonKey(name: 'duration_minutes')
  final int? durationMinutes;
  final String? type;
  final String? reason;
  final String? status;
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;
  final UserModel? receiver;
  final UserModel? caller;

  ScheduledCallModel({
    required this.id,
    required this.callerId,
    required this.receiverId,
    this.callDateTime,
    this.durationMinutes,
    this.type,
    this.reason,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.receiver,
    this.caller,
  });

  factory ScheduledCallModel.fromJson(Map<String, dynamic> json) =>
      _$ScheduledCallModelFromJson(json);

  Map<String, dynamic> toJson() => _$ScheduledCallModelToJson(this);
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