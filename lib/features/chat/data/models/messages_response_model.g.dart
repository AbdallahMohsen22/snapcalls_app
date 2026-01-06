// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'messages_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessagesResponseModel _$MessagesResponseModelFromJson(
  Map<String, dynamic> json,
) => MessagesResponseModel(
  status: json['status'] as String,
  data: json['data'] == null
      ? null
      : MessagesData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MessagesResponseModelToJson(
  MessagesResponseModel instance,
) => <String, dynamic>{'status': instance.status, 'data': instance.data};

MessagesData _$MessagesDataFromJson(Map<String, dynamic> json) => MessagesData(
  currentPage: (json['current_page'] as num?)?.toInt(),
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => MessageModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  firstPageUrl: json['first_page_url'] as String?,
  from: (json['from'] as num?)?.toInt(),
  lastPage: (json['last_page'] as num?)?.toInt(),
  lastPageUrl: json['last_page_url'] as String?,
  perPage: (json['per_page'] as num?)?.toInt(),
  prevPageUrl: json['prev_page_url'] as String?,
  nextPageUrl: json['next_page_url'] as String?,
  path: json['path'] as String?,
  to: (json['to'] as num?)?.toInt(),
  total: (json['total'] as num?)?.toInt(),
);

Map<String, dynamic> _$MessagesDataToJson(MessagesData instance) =>
    <String, dynamic>{
      'current_page': instance.currentPage,
      'data': instance.data,
      'first_page_url': instance.firstPageUrl,
      'from': instance.from,
      'last_page': instance.lastPage,
      'last_page_url': instance.lastPageUrl,
      'per_page': instance.perPage,
      'prev_page_url': instance.prevPageUrl,
      'next_page_url': instance.nextPageUrl,
      'path': instance.path,
      'to': instance.to,
      'total': instance.total,
    };
