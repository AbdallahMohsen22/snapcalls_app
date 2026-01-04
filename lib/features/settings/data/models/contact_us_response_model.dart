import 'package:json_annotation/json_annotation.dart';

part 'contact_us_response_model.g.dart';

@JsonSerializable()
class ContactUsResponseModel {
  final String? status;
  final String? message;
  final ContactUsData? data;

  ContactUsResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory ContactUsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ContactUsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ContactUsResponseModelToJson(this);
}

@JsonSerializable()
class ContactUsData {
  final int? id;
  final String? name;
  final String? email;
  final String? phone;
  final String? subject;
  final String? message;
  @JsonKey(name: 'ip_address')
  final String? ipAddress;
  @JsonKey(name: 'is_read')
  final bool? isRead;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  ContactUsData({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.subject,
    this.message,
    this.ipAddress,
    this.isRead,
    this.createdAt,
    this.updatedAt,
  });

  factory ContactUsData.fromJson(Map<String, dynamic> json) =>
      _$ContactUsDataFromJson(json);

  Map<String, dynamic> toJson() => _$ContactUsDataToJson(this);
}
