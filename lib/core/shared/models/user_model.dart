class UserModel {
  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.createdAt,
    required this.updatedAt,
    this.phone,
    this.address,
    this.avatar,
    this.emailVerifiedAt,
    this.otp,
    this.fcmDeviceToken,
    this.status,
    this.createdBy,
    this.updatedBy,
    this.loginCount,
    this.logoutCount,
    this.lastLoginDate,
    this.lastLogoutDate,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'],
      address: json['address'],
      avatar: json['avatar'],
      emailVerifiedAt: json['email_verified_at'],
      otp: json['otp']?.toString(),
      fcmDeviceToken: json['fcm_device_token'],
      status: json['status'],
      createdBy: json['created_by'],
      updatedBy: json['updated_by'],
      loginCount: json['login_count'],
      logoutCount: json['logout_count'],
      lastLoginDate: json['last_login_date'],
      lastLogoutDate: json['last_logout_date'],
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }
  final int id;
  final String name;
  final String email;
  final String? phone;
  final String? address;
  final String? avatar;
  final String? emailVerifiedAt;
  final String? otp;
  final String? fcmDeviceToken;
  final int? status;
  final int? createdBy;
  final int? updatedBy;
  final int? loginCount;
  final int? logoutCount;
  final String? lastLoginDate;
  final String? lastLogoutDate;
  final String createdAt;
  final String updatedAt;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'address': address,
      'avatar': avatar,
      'email_verified_at': emailVerifiedAt,
      'otp': otp,
      'fcm_device_token': fcmDeviceToken,
      'status': status,
      'created_by': createdBy,
      'updated_by': updatedBy,
      'login_count': loginCount,
      'logout_count': logoutCount,
      'last_login_date': lastLoginDate,
      'last_logout_date': lastLogoutDate,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
