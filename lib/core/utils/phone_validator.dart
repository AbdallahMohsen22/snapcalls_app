/// Phone number rules for the sign-in / sign-up phone field.
///
/// Saudi Arabia, Sweden and Egypt (the app's favorite countries) get strict
/// mobile rules; every other country gets a general E.164 length check.
library;

enum PhoneValidationError { empty, invalid }

class PhoneRule {
  const PhoneRule({
    this.pattern,
    required this.hint,
    required this.example,
    required this.maxInputLength,
  });

  /// Matches the national number without the leading trunk 0.
  /// Null means the generic E.164 length check applies.
  final RegExp? pattern;

  /// Placeholder shown in the empty field, e.g. `5X XXX XXXX`.
  final String hint;

  /// A full valid example shown in the error message.
  final String example;

  /// Max digits the user can type (includes an optional leading 0).
  final int maxInputLength;
}

class PhoneValidationResult {
  const PhoneValidationResult._({this.e164, this.error});

  const PhoneValidationResult.valid(String e164) : this._(e164: e164);

  const PhoneValidationResult.invalid(PhoneValidationError error)
    : this._(error: error);

  /// Full number in international format, e.g. `+966512345678`.
  final String? e164;
  final PhoneValidationError? error;

  bool get isValid => e164 != null;
}

class PhoneValidator {
  PhoneValidator._();

  static const String saudiDialCode = '+966';
  static const String swedenDialCode = '+46';
  static const String egyptDialCode = '+20';

  /// Country preselected in the phone field.
  static const String defaultDialCode = swedenDialCode;

  /// Shown at the top of the country picker, in this order.
  static const List<String> favoriteDialCodes = [
    swedenDialCode,
    saudiDialCode,
    egyptDialCode,
  ];

  static final Map<String, PhoneRule> _rules = {
    // Saudi mobile: 5XXXXXXXX (9 digits), typed as 05XXXXXXXX or 5XXXXXXXX.
    saudiDialCode: PhoneRule(
      pattern: RegExp(r'^5\d{8}$'),
      hint: '5X XXX XXXX',
      example: '+966 512345678',
      maxInputLength: 10,
    ),
    // Swedish mobile: 7XXXXXXXX (9 digits), typed as 07XXXXXXXX or 7XXXXXXXX.
    swedenDialCode: PhoneRule(
      pattern: RegExp(r'^7\d{8}$'),
      hint: '7X XXX XX XX',
      example: '+46 701234567',
      maxInputLength: 10,
    ),
    // Egyptian mobile: 10/11/12/15 + 8 digits, typed as 01XXXXXXXXX or 1XXXXXXXXX.
    egyptDialCode: PhoneRule(
      pattern: RegExp(r'^1[0125]\d{8}$'),
      hint: '1X XXXX XXXX',
      example: '+20 1012345678',
      maxInputLength: 11,
    ),
  };

  static const PhoneRule _fallbackRule = PhoneRule(
    hint: '',
    example: '',
    maxInputLength: 14,
  );

  static PhoneRule ruleFor(String dialCode) =>
      _rules[dialCode] ?? _fallbackRule;

  /// Turns Arabic-Indic / Persian digits into ASCII and drops everything
  /// that is not a digit.
  static String digitsOnly(String input) {
    final buffer = StringBuffer();
    for (final rune in input.runes) {
      if (rune >= 0x30 && rune <= 0x39) {
        buffer.writeCharCode(rune);
      } else if (rune >= 0x0660 && rune <= 0x0669) {
        buffer.writeCharCode(0x30 + rune - 0x0660);
      } else if (rune >= 0x06F0 && rune <= 0x06F9) {
        buffer.writeCharCode(0x30 + rune - 0x06F0);
      }
    }
    return buffer.toString();
  }

  /// National number for [dialCode]: strips a pasted country code
  /// (`+966…`, `00966…`, `966…`) and the local trunk `0`.
  static String nationalNumber(String dialCode, String raw) {
    var digits = digitsOnly(raw);
    final codeDigits = digitsOnly(dialCode);
    if (digits.startsWith('00$codeDigits')) {
      digits = digits.substring(2 + codeDigits.length);
    } else if (raw.trim().startsWith('+') && digits.startsWith(codeDigits)) {
      digits = digits.substring(codeDigits.length);
    } else if (digits.startsWith(codeDigits) &&
        digits.length > ruleFor(dialCode).maxInputLength - 1) {
      digits = digits.substring(codeDigits.length);
    }
    if (digits.startsWith('0')) digits = digits.substring(1);
    return digits;
  }

  static PhoneValidationResult validate(String dialCode, String raw) {
    if (digitsOnly(raw).isEmpty) {
      return const PhoneValidationResult.invalid(PhoneValidationError.empty);
    }
    final national = nationalNumber(dialCode, raw);
    final pattern = ruleFor(dialCode).pattern;
    final codeDigits = digitsOnly(dialCode);

    final bool ok;
    if (pattern != null) {
      ok = pattern.hasMatch(national);
    } else {
      // E.164: at most 15 digits including the country code.
      ok =
          national.length >= 6 &&
          national.length + codeDigits.length <= 15 &&
          !national.startsWith('0');
    }
    if (!ok) {
      return const PhoneValidationResult.invalid(PhoneValidationError.invalid);
    }
    return PhoneValidationResult.valid('+$codeDigits$national');
  }
}
