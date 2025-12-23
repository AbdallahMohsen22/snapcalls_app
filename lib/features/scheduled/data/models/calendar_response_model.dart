import 'package:json_annotation/json_annotation.dart';

part 'calendar_response_model.g.dart';

@JsonSerializable(createToJson: false)
class CalendarResponseModel {
  final Map<String, dynamic> data;

  CalendarResponseModel({
    required this.data,
  });

  factory CalendarResponseModel.fromJson(Map<String, dynamic> json) {
    // If the response is already a map, use it directly
    // Otherwise, wrap it in a data field
    if (json.containsKey('data')) {
      return CalendarResponseModel(data: json['data'] as Map<String, dynamic>);
    }
    // If the entire response is the calendar data, use it as data
    return CalendarResponseModel(data: json);
  }
}

