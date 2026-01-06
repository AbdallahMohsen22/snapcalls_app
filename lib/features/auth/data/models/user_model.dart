import 'package:json_annotation/json_annotation.dart';
import 'package:snapcalls_app/features/auth/login/data/models/login_response_model.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String? avatar;
  final String? bio;

  @JsonKey(name: 'truecaller_name')
  final String? truecallerName;

  @JsonKey(name: 'is_verified')
  final bool isVerified;

  @JsonKey(name: 'otp_expires_at')
  final String? otpExpiresAt;

  @JsonKey(name: 'fcm_token')
  final String? fcmToken;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  @JsonKey(name: 'call_balance')
  final int? callBalance;

  @JsonKey(name: 'group_call_balance')
  final int? groupCallBalance;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.avatar,
    this.bio,
    this.truecallerName,
    required this.isVerified,
    this.otpExpiresAt,
    this.fcmToken,
    this.createdAt,
    this.updatedAt,
    this.callBalance,
    this.groupCallBalance,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  factory UserModel.fromLoginUserModel(LoginUserModel loginUser) {
    return UserModel(
      id: loginUser.id,
      name: loginUser.name,
      email: loginUser.email,
      phone: loginUser.phone,
      avatar: loginUser.avatar,
      bio: loginUser.bio,
      truecallerName: loginUser.truecallerName,
      isVerified: loginUser.isVerified,
      otpExpiresAt: loginUser.otpExpiresAt,
      fcmToken: loginUser.fcmToken,
      createdAt: loginUser.createdAt,
      updatedAt: loginUser.updatedAt,
      callBalance: null, // LoginUserModel might not have these
      groupCallBalance: null,
    );
  }

  UserModel copyWith({
    int? id,
    String? name,
    String? email,
    String? phone,
    String? avatar,
    String? bio,
    String? truecallerName,
    bool? isVerified,
    String? otpExpiresAt,
    String? fcmToken,
    String? createdAt,
    String? updatedAt,
    int? callBalance,
    int? groupCallBalance,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      avatar: avatar ?? this.avatar,
      bio: bio ?? this.bio,
      truecallerName: truecallerName ?? this.truecallerName,
      isVerified: isVerified ?? this.isVerified,
      otpExpiresAt: otpExpiresAt ?? this.otpExpiresAt,
      fcmToken: fcmToken ?? this.fcmToken,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      callBalance: callBalance ?? this.callBalance,
      groupCallBalance: groupCallBalance ?? this.groupCallBalance,
    );
  }
}
