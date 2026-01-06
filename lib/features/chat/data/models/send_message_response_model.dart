import 'package:json_annotation/json_annotation.dart';
import 'message_model.dart';

part 'send_message_response_model.g.dart';

@JsonSerializable()
class SendMessageResponseModel {
  final String status;
  final String? message;
  final MessageModel? data;

  SendMessageResponseModel({
    required this.status,
    this.message,
    this.data,
  });

  factory SendMessageResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SendMessageResponseModelFromJson(json);
  Map<String, dynamic> toJson() => _$SendMessageResponseModelToJson(this);
}
