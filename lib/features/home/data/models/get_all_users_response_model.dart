import 'package:json_annotation/json_annotation.dart';

part 'get_all_users_response_model.g.dart';

@JsonSerializable()
class GetAllUsersResponseModel {
  @JsonKey(defaultValue: [])
  final List<AllUsersModel> users;

  const GetAllUsersResponseModel({
    required this.users,
  });

  factory GetAllUsersResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllUsersResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetAllUsersResponseModelToJson(this);
}

@JsonSerializable()
class AllUsersModel {
  final int id;
  final String? name;
  final String? email;
  final String? phone;
  final String? avatar;
  final String? bio;

  @JsonKey(name: 'truecaller_name')
  final String? truecallerName;

  @JsonKey(name: 'is_verified')
  final bool? isVerified;

  @JsonKey(name: 'otp_expires_at')
  final String? otpExpiresAt;

  @JsonKey(name: 'fcm_token')
  final String? fcmToken;

  @JsonKey(name: 'created_at')
  final String createdAt;

  @JsonKey(name: 'updated_at')
  final String updatedAt;

  const AllUsersModel({
    required this.id,
    this.name,
    this.email,
    this.phone,
    this.avatar,
    this.bio,
    this.truecallerName,
    required this.isVerified,
    this.otpExpiresAt,
    this.fcmToken,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AllUsersModel.fromJson(Map<String, dynamic> json) =>
      _$AllUsersModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$AllUsersModelToJson(this);
}
