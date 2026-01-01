// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unread_count_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UnreadCountResponseModel _$UnreadCountResponseModelFromJson(
  Map<String, dynamic> json,
) => UnreadCountResponseModel(
  status: json['status'] as String?,
  data: json['data'] == null
      ? null
      : UnreadCountDataModel.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$UnreadCountResponseModelToJson(
  UnreadCountResponseModel instance,
) => <String, dynamic>{'status': instance.status, 'data': instance.data};

UnreadCountDataModel _$UnreadCountDataModelFromJson(
  Map<String, dynamic> json,
) => UnreadCountDataModel(
  unreadCount: (json['unread_count'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$UnreadCountDataModelToJson(
  UnreadCountDataModel instance,
) => <String, dynamic>{'unread_count': instance.unreadCount};
