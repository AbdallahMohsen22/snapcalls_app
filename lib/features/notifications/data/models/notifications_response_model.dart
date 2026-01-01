import 'package:json_annotation/json_annotation.dart';
import 'package:snapcalls_app/features/notifications/data/models/notification_model.dart';

part 'notifications_response_model.g.dart';

@JsonSerializable()
class NotificationsResponseModel {
  final String? status;
  final NotificationsPaginationModel? data;

  NotificationsResponseModel({
    this.status,
    this.data,
  });

  factory NotificationsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationsResponseModelToJson(this);
}

@JsonSerializable()
class NotificationsPaginationModel {
  @JsonKey(name: 'current_page')
  final int? currentPage;
  final List<NotificationModel>? data;
  @JsonKey(name: 'first_page_url')
  final String? firstPageUrl;
  final int? from;
  @JsonKey(name: 'last_page')
  final int? lastPage;
  @JsonKey(name: 'last_page_url')
  final String? lastPageUrl;
  @JsonKey(name: 'next_page_url')
  final String? nextPageUrl;
  final String? path;
  @JsonKey(name: 'per_page')
  final int? perPage;
  @JsonKey(name: 'prev_page_url')
  final String? prevPageUrl;
  final int? to;
  final int? total;
  final List<PaginationLinkModel>? links;

  NotificationsPaginationModel({
    this.currentPage,
    this.data,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
    this.links,
  });

  factory NotificationsPaginationModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationsPaginationModelFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationsPaginationModelToJson(this);
}

@JsonSerializable()
class PaginationLinkModel {
  final String? url;
  final String? label;
  final bool? active;

  PaginationLinkModel({
    this.url,
    this.label,
    this.active,
  });

  factory PaginationLinkModel.fromJson(Map<String, dynamic> json) =>
      _$PaginationLinkModelFromJson(json);

  Map<String, dynamic> toJson() => _$PaginationLinkModelToJson(this);
}
