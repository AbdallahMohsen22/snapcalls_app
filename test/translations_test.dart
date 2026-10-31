import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Every text in the English file must exist in Arabic and Swedish,
/// otherwise that text silently falls back to English in those languages.
void main() {
  Map<String, dynamic> load(String lang) =>
      jsonDecode(File('lib/l10n/intl_$lang.arb').readAsStringSync())
          as Map<String, dynamic>;

  Set<String> keysOf(Map<String, dynamic> arb) =>
      arb.keys.where((k) => !k.startsWith('@')).toSet();

  final en = load('en');
  final english = keysOf(en);

  for (final lang in ['ar', 'sv']) {
    test('$lang has every English key', () {
      final missing = english.difference(keysOf(load(lang)));
      expect(missing, isEmpty, reason: 'Missing in intl_$lang.arb: $missing');
    });

    test('$lang keeps the same {placeholders}', () {
      final arb = load(lang);
      final placeholder = RegExp(r'\{(\w+)\}');
      final broken = <String>[];
      for (final key in english) {
        final source = en[key];
        final translated = arb[key];
        if (source is! String || translated is! String) continue;
        final a = placeholder.allMatches(source).map((m) => m[1]).toSet();
        final b = placeholder.allMatches(translated).map((m) => m[1]).toSet();
        if (!a.containsAll(b) || !b.containsAll(a)) broken.add(key);
      }
      expect(broken, isEmpty, reason: 'Placeholder mismatch: $broken');
    });
  }
}
