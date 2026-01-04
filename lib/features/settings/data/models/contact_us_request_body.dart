import 'package:json_annotation/json_annotation.dart';

part 'contact_us_request_body.g.dart';

@JsonSerializable()
class ContactUsRequestBody {
  final String name;
  final String email;
  final String phone;
  final String subject;
  final String message;

  ContactUsRequestBody({
    required this.name,
    required this.email,
    required this.phone,
    required this.subject,
    required this.message,
  });

  Map<String, dynamic> toJson() => _$ContactUsRequestBodyToJson(this);
}
