import 'package:json_annotation/json_annotation.dart';

part 'update_profile_response_model.g.dart';

@JsonSerializable()
class UpdateProfileResponseModel {
  final String? status;
  final String? message;
  final UpdateProfileData? data;

  UpdateProfileResponseModel({
    this.status,
    this.message,
    this.data,
  });

  factory UpdateProfileResponseModel.fromJson(Map<String, dynamic> json) =>
      _$UpdateProfileResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateProfileResponseModelToJson(this);
}

@JsonSerializable()
class UpdateProfileData {
  final int? id;
  final String? name;
  final String? email;
  final String? phone;
  final String? avatar;
  @JsonKey(name: 'fcm_token')
  final String? fcmToken;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  UpdateProfileData({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.avatar,
    this.fcmToken,
    this.updatedAt,
  });

  factory UpdateProfileData.fromJson(Map<String, dynamic> json) =>
      _$UpdateProfileDataFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateProfileDataToJson(this);
}
