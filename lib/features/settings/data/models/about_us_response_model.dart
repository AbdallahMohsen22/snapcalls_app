import 'package:json_annotation/json_annotation.dart';

part 'about_us_response_model.g.dart';

@JsonSerializable()
class AboutUsResponseModel {
  final bool? status;
  final String? message;
  final AboutUsData? data;

  AboutUsResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory AboutUsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AboutUsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$AboutUsResponseModelToJson(this);
}

@JsonSerializable()
class AboutUsData {
  final int? id;

  @JsonKey(name: 'footer_text_ar')
  final String? footerTextAr;

  @JsonKey(name: 'footer_text_en')
  final String? footerTextEn;

  @JsonKey(name: 'goals_image')
  final String? goalsImage;

  @JsonKey(name: 'goals_ar')
  final String? goalsAr;

  @JsonKey(name: 'goals_en')
  final String? goalsEn;

  @JsonKey(name: 'our_message_image')
  final String? ourMessageImage;

  @JsonKey(name: 'our_message_ar')
  final String? ourMessageAr;

  @JsonKey(name: 'our_message_en')
  final String? ourMessageEn;

  @JsonKey(name: 'our_vision_image')
  final String? ourVisionImage;

  @JsonKey(name: 'our_vision_ar')
  final String? ourVisionAr;

  @JsonKey(name: 'our_vision_en')
  final String? ourVisionEn;

  @JsonKey(name: 'created_at')
  final DateTime? createdAt;

  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  AboutUsData({
    this.id,
    this.footerTextAr,
    this.footerTextEn,
    this.goalsImage,
    this.goalsAr,
    this.goalsEn,
    this.ourMessageImage,
    this.ourMessageAr,
    this.ourMessageEn,
    this.ourVisionImage,
    this.ourVisionAr,
    this.ourVisionEn,
    this.createdAt,
    this.updatedAt,
  });

  factory AboutUsData.fromJson(Map<String, dynamic> json) =>
      _$AboutUsDataFromJson(json);

  Map<String, dynamic> toJson() => _$AboutUsDataToJson(this);
}
