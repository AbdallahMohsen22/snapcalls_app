// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_scheduled_calls_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ScheduledCallsResponseWrapper _$ScheduledCallsResponseWrapperFromJson(
        Map<String, dynamic> json) =>
    ScheduledCallsResponseWrapper(
      acceptedCalls: GetAllScheduledCallsResponseModel.fromJson(
          json['accepted_calls'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ScheduledCallsResponseWrapperToJson(
        ScheduledCallsResponseWrapper instance) =>
    <String, dynamic>{
      'accepted_calls': instance.acceptedCalls,
    };

GetAllScheduledCallsResponseModel _$GetAllScheduledCallsResponseModelFromJson(
        Map<String, dynamic> json) =>
    GetAllScheduledCallsResponseModel(
      currentPage: (json['current_page'] as num?)?.toInt(),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ScheduledCallModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      firstPageUrl: json['first_page_url'] as String?,
      from: (json['from'] as num?)?.toInt(),
      lastPage: (json['last_page'] as num?)?.toInt(),
      lastPageUrl: json['last_page_url'] as String?,
      links: (json['links'] as List<dynamic>?)
          ?.map((e) => PaginationLinkModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextPageUrl: json['next_page_url'] as String?,
      path: json['path'] as String?,
      perPage: (json['per_page'] as num?)?.toInt(),
      prevPageUrl: json['prev_page_url'] as String?,
      to: (json['to'] as num?)?.toInt(),
      total: (json['total'] as num?)?.toInt(),
    );

Map<String, dynamic> _$GetAllScheduledCallsResponseModelToJson(
        GetAllScheduledCallsResponseModel instance) =>
    <String, dynamic>{
      'current_page': instance.currentPage,
      'data': instance.data,
      'first_page_url': instance.firstPageUrl,
      'from': instance.from,
      'last_page': instance.lastPage,
      'last_page_url': instance.lastPageUrl,
      'links': instance.links,
      'next_page_url': instance.nextPageUrl,
      'path': instance.path,
      'per_page': instance.perPage,
      'prev_page_url': instance.prevPageUrl,
      'to': instance.to,
      'total': instance.total,
    };

ScheduledCallModel _$ScheduledCallModelFromJson(Map<String, dynamic> json) =>
    ScheduledCallModel(
      id: (json['id'] as num).toInt(),
      callerId: (json['caller_id'] as num).toInt(),
      receiverId: (json['receiver_id'] as num).toInt(),
      callDateTime: json['call_date_time'] == null
          ? null
          : DateTime.parse(json['call_date_time'] as String),
      durationMinutes: (json['duration_minutes'] as num?)?.toInt(),
      type: json['type'] as String?,
      reason: json['reason'] as String?,
      status: json['status'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
      receiver: json['receiver'] == null
          ? null
          : UserModel.fromJson(json['receiver'] as Map<String, dynamic>),
      caller: json['caller'] == null
          ? null
          : UserModel.fromJson(json['caller'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ScheduledCallModelToJson(ScheduledCallModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'caller_id': instance.callerId,
      'receiver_id': instance.receiverId,
      'call_date_time': instance.callDateTime?.toIso8601String(),
      'duration_minutes': instance.durationMinutes,
      'type': instance.type,
      'reason': instance.reason,
      'status': instance.status,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'receiver': instance.receiver,
      'caller': instance.caller,
    };

PaginationLinkModel _$PaginationLinkModelFromJson(Map<String, dynamic> json) =>
    PaginationLinkModel(
      url: json['url'] as String?,
      label: json['label'] as String,
      active: json['active'] as bool,
    );

Map<String, dynamic> _$PaginationLinkModelToJson(
        PaginationLinkModel instance) =>
    <String, dynamic>{
      'url': instance.url,
      'label': instance.label,
      'active': instance.active,
    };
