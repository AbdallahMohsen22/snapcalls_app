import 'package:json_annotation/json_annotation.dart';

part 'privacy_policy_response_model.g.dart';

@JsonSerializable()
class PrivacyPolicyResponseModel {
  final bool? status;
  final String? message;
  final PrivacyPolicyData? data;

  PrivacyPolicyResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory PrivacyPolicyResponseModel.fromJson(Map<String, dynamic> json) =>
      _$PrivacyPolicyResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$PrivacyPolicyResponseModelToJson(this);
}

@JsonSerializable()
class PrivacyPolicyData {
  final int? id;

  @JsonKey(name: 'content_ar')
  final String? contentAr;

  @JsonKey(name: 'content_en')
  final String? contentEn;

  @JsonKey(name: 'created_at')
  final DateTime? createdAt;

  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  PrivacyPolicyData({
    this.id,
    this.contentAr,
    this.contentEn,
    this.createdAt,
    this.updatedAt,
  });

  factory PrivacyPolicyData.fromJson(Map<String, dynamic> json) =>
      _$PrivacyPolicyDataFromJson(json);

  Map<String, dynamic> toJson() => _$PrivacyPolicyDataToJson(this);
}
