import 'package:flutter_test/flutter_test.dart';
import 'package:snapcalls_app/core/utils/phone_validator.dart';

void main() {
  String? e164(String code, String raw) =>
      PhoneValidator.validate(code, raw).e164;

  test('Saudi mobile numbers', () {
    expect(e164('+966', '512345678'), '+966512345678');
    expect(e164('+966', '0512345678'), '+966512345678');
    expect(e164('+966', '+966512345678'), '+966512345678');
    expect(e164('+966', '00966512345678'), '+966512345678');
    expect(e164('+966', '٠٥١٢٣٤٥٦٧٨'), '+966512345678');
    expect(e164('+966', '412345678'), isNull);
    expect(e164('+966', '51234567'), isNull);
  });

  test('Swedish mobile numbers', () {
    expect(e164('+46', '701234567'), '+46701234567');
    expect(e164('+46', '0701234567'), '+46701234567');
    expect(e164('+46', '46701234567'), '+46701234567');
    expect(e164('+46', '81234567'), isNull);
  });

  test('Egyptian mobile numbers', () {
    expect(e164('+20', '1012345678'), '+201012345678');
    expect(e164('+20', '01112345678'), '+201112345678');
    expect(e164('+20', '01512345678'), '+201512345678');
    expect(e164('+20', '01312345678'), isNull);
    expect(e164('+20', '012345678'), isNull);
  });

  test('Other countries use the E.164 length check', () {
    expect(e164('+1', '2025550123'), '+12025550123');
    expect(e164('+1', '123'), isNull);
  });

  test('Empty input', () {
    expect(
      PhoneValidator.validate('+966', ' ').error,
      PhoneValidationError.empty,
    );
  });
}
