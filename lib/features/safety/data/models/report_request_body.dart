import 'package:json_annotation/json_annotation.dart';

part 'report_request_body.g.dart';

/// Body of `POST reports`: a user reporting another user, or one of their
/// chat messages, for objectionable content (App Store Guideline 1.2).
@JsonSerializable(includeIfNull: false)
class ReportRequestBody {
  @JsonKey(name: 'reported_user_id')
  final int reportedUserId;

  /// One of: `spam`, `harassment`, `inappropriate`, `impersonation`, `other`.
  final String reason;

  final String? details;

  /// Set when a specific chat message is reported.
  @JsonKey(name: 'message_id')
  final int? messageId;

  @JsonKey(name: 'chat_id')
  final int? chatId;

  const ReportRequestBody({
    required this.reportedUserId,
    required this.reason,
    this.details,
    this.messageId,
    this.chatId,
  });

  factory ReportRequestBody.fromJson(Map<String, dynamic> json) =>
      _$ReportRequestBodyFromJson(json);

  Map<String, dynamic> toJson() => _$ReportRequestBodyToJson(this);
}
