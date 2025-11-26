// ignore_for_file: avoid_dynamic_calls
import 'dart:convert';

import 'package:snapcalls_app/core/core.dart';
import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:equatable/equatable.dart';

/// Represents a JWT token with its associated payload.
class Token extends Equatable {
  const Token({this.accessToken, this.payload});

  /// Factory method to create a Token from a JWT string.
  factory Token.fromJWT(String token) {
    return decodeToken(token);
  }

  final String? accessToken;
  final Payload? payload;

  /// Decodes a JWT string and returns a Token instance.
  static Token decodeToken(String token) {
    try {
      final decodedToken = JWT.decode(token);
      final payload = decodedToken.payload;

      final tokenInstance = Token(
        accessToken: token,
        payload: Payload(
          id: payload["_id"],
          role: payload["role"],
          deviceId: payload["deviceId"],
          jwtID: payload["jti"],
          ipAddress: payload["ipAddress"],
          issuedAt: payload["iat"],
          issuedAtInDateTime: formatEpochTime(payload["iat"]),
          expirationTime: payload["exp"],
          expirationTimeInDateTime: formatEpochTime(payload["exp"]),
          audience: payload["aud"],
          issuer: payload["iss"],
        ),
      );

      if (!tokenInstance.payload!.isValid) {
        throw JWTException("Missing mandatory fields in payload.");
      }

      return tokenInstance;
    } catch (e) {
      logE("Invalid or malformed JWT token: $e");
      throw JWTException("Invalid or malformed JWT token: $e");
    }
  }

  /// Checks whether the token is expired.
  bool get isExpired {
    if (payload?.expirationTime == null) return true;
    final expiryDate = DateTime.fromMillisecondsSinceEpoch(
      payload!.expirationTime!.toInt() * 1000,
    );
    return DateTime.now().isAfter(expiryDate);
  }

  @override
  List<Object?> get props => [accessToken, payload];

  @override
  String toString() {
    return jsonEncode({
      "accessToken": accessToken,
      "payload": payload?.toJson(),
    });
  }
}

/// Represents the payload of a JWT token.
class Payload extends Equatable {
  const Payload({
    this.id,
    this.role,
    this.deviceId,
    this.jwtID,
    this.ipAddress,
    this.issuedAt,
    this.issuedAtInDateTime,
    this.expirationTime,
    this.expirationTimeInDateTime,
    this.audience,
    this.issuer,
  });

  final String? audience;
  final String? deviceId;
  final num? expirationTime;
  final String? expirationTimeInDateTime;
  final num? issuedAt;
  final String? issuedAtInDateTime;
  final String? id;
  final String? ipAddress;
  final String? issuer;
  final String? jwtID;
  final String? role;

  /// Validates the mandatory fields of the payload.
  bool get isValid {
    return id != null && role != null && expirationTime != null;
  }

  @override
  List<Object?> get props => [
    id,
    role,
    deviceId,
    jwtID,
    ipAddress,
    issuedAt,
    expirationTime,
    audience,
    issuer,
  ];

  /// Converts the payload to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "role": role,
      "deviceId": deviceId,
      "jwtID": jwtID,
      "ipAddress": ipAddress,
      "issuedAt": issuedAt,
      "expirationTime": expirationTime,
      "audience": audience,
      "issuer": issuer,
    };
  }

  @override
  String toString() {
    return jsonEncode(toJson());
  }
}

/// Formats an epoch time to a readable string.
String? formatEpochTime(num? epochTime) {
  if (epochTime == null) return null;
  return DateTime.fromMillisecondsSinceEpoch(
    epochTime.toInt() * 1000,
  ).stringFormat(DateFormatType.fullGmtWithTimezone);
}

/* {
  "_id": "674b506a00a815263dd2ef4f",
  "role": "user",
  "deviceId": "device 1234",
  "jti": "c1916def-034c-45ff-8d86-300d1f8757b1",
  "ipAddress": "::1",
  "iat": 1733060985,
  "exp": 1733071785,
  "aud": "authAPI application",
  "iss": "authAPI.com"
} */
