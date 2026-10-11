import 'package:flutter_test/flutter_test.dart';
import 'package:snapcalls_app/features/calls/data/models/call_session_response_model.dart';

void main() {
  group('parseCallDurationLimit', () {
    test('open-ended values return null', () {
      expect(parseCallDurationLimit('open'), isNull);
      expect(parseCallDurationLimit(''), isNull);
      expect(parseCallDurationLimit(null), isNull);
      expect(parseCallDurationLimit(0), isNull);
      expect(parseCallDurationLimit('0'), isNull);
    });

    test('numbers and numeric strings', () {
      expect(parseCallDurationLimit(3), 3);
      expect(parseCallDurationLimit('3'), 3);
      expect(parseCallDurationLimit(' 10 '), 10);
    });

    test('labelled strings from the incoming-call push', () {
      expect(parseCallDurationLimit('1 min'), 1);
      expect(parseCallDurationLimit('5 minutes'), 5);
      expect(parseCallDurationLimit('٣ دقائق'), 3);
    });

    test('clock strings', () {
      expect(parseCallDurationLimit('00:05:00'), 5);
      expect(parseCallDurationLimit('05:00'), 5);
      expect(parseCallDurationLimit('00:01:30'), 2);
    });
  });
}
