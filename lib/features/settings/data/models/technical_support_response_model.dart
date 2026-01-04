import 'package:json_annotation/json_annotation.dart';

part 'technical_support_response_model.g.dart';

@JsonSerializable()
class TechnicalSupportResponseModel {
  final bool? status;
  final String? message;
  final TechnicalSupportData? data;

  TechnicalSupportResponseModel({this.status, this.message, this.data});

  factory TechnicalSupportResponseModel.fromJson(Map<String, dynamic> json) =>
      _$TechnicalSupportResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$TechnicalSupportResponseModelToJson(this);
}

@JsonSerializable()
class TechnicalSupportData {
  @JsonKey(name: 'support_phone')
  final String? supportPhone;
  @JsonKey(name: 'support_email')
  final String? supportEmail;
  @JsonKey(name: 'support_address')
  final String? supportAddress;

  TechnicalSupportData({
    this.supportPhone,
    this.supportEmail,
    this.supportAddress,
  });

  factory TechnicalSupportData.fromJson(Map<String, dynamic> json) =>
      _$TechnicalSupportDataFromJson(json);

  Map<String, dynamic> toJson() => _$TechnicalSupportDataToJson(this);
}
