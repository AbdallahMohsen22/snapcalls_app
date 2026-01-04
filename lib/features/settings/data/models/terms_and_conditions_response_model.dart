import 'package:json_annotation/json_annotation.dart';

part 'terms_and_conditions_response_model.g.dart';

@JsonSerializable()
class TermsAndConditionsResponseModel {
  final bool? status;
  final String? message;
  final TermsAndConditionsData? data;

  TermsAndConditionsResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory TermsAndConditionsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$TermsAndConditionsResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$TermsAndConditionsResponseModelToJson(this);
}

@JsonSerializable()
class TermsAndConditionsData {
  final int? id;
  @JsonKey(name: 'content_ar')
  final String? contentAr;
  @JsonKey(name: 'content_en')
  final String? contentEn;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  TermsAndConditionsData({
    this.id,
    this.contentAr,
    this.contentEn,
    this.createdAt,
    this.updatedAt,
  });

  factory TermsAndConditionsData.fromJson(Map<String, dynamic> json) =>
      _$TermsAndConditionsDataFromJson(json);

  Map<String, dynamic> toJson() => _$TermsAndConditionsDataToJson(this);
}
