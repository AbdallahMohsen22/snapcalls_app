// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'start_group_call_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StartGroupCallResponseModel _$StartGroupCallResponseModelFromJson(
  Map<String, dynamic> json,
) => StartGroupCallResponseModel(
  role: json['role'] as String?,
  groupCall: json['groupCall'] == null
      ? null
      : GroupCallModel.fromJson(json['groupCall'] as Map<String, dynamic>),
  agoraToken: json['agoraToken'] as String?,
);

Map<String, dynamic> _$StartGroupCallResponseModelToJson(
  StartGroupCallResponseModel instance,
) => <String, dynamic>{
  'role': instance.role,
  'groupCall': instance.groupCall,
  'agoraToken': instance.agoraToken,
};
