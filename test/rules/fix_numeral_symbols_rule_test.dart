// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. The expected values come from running Virastar (npm 0.22.1) with
// only the matching option enabled (see tool/virastar_reference.js), except
// where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = FixNumeralSymbolsRule();

  const cases = <(String, String, String)>[
    ('percent after a Persian digit', '\u06F1\u06F2%', '\u06F1\u06F2\u066A'),
    (
      'a space before the percent sign is not handled',
      '\u06F1\u06F2 %',
      '\u06F1\u06F2 %'
    ),
    ('decimal point', '\u06F3.\u06F1\u06F4', '\u06F3\u066B\u06F1\u06F4'),
    (
      'thousands comma',
      '\u06F1,\u06F0\u06F0\u06F0',
      '\u06F1\u066C\u06F0\u06F0\u06F0'
    ),
    (
      'two thousands commas',
      '\u06F1,\u06F0\u06F0\u06F0,\u06F0\u06F0\u06F0',
      '\u06F1\u066C\u06F0\u06F0\u06F0\u066C\u06F0\u06F0\u06F0'
    ),
    ('a trailing dot is kept', '\u06F3.', '\u06F3.'),
    ('a trailing comma is kept', '\u06F3,', '\u06F3,'),
    (
      'digit after a Latin letter',
      'a\u06F3.\u06F1\u06F4',
      'a\u06F3\u066B\u06F1\u06F4'
    ),
    ('English digits are not touched', '1.5', '1.5'),
    (
      'already a Persian percent sign',
      '\u06F1\u06F2\u066A',
      '\u06F1\u06F2\u066A'
    ),
    (
      'two decimal points',
      '\u06F1.\u06F2.\u06F3',
      '\u06F1\u066B\u06F2\u066B\u06F3'
    ),
    ('two percent signs', '\u06F1\u06F2%%', '\u06F1\u06F2\u066A%'),
    ('percent sign before a digit', '% \u06F1\u06F2', '% \u06F1\u06F2'),
    (
      'percent sign then a letter',
      '\u06F1\u06F2 %\u0648',
      '\u06F1\u06F2 %\u0648'
    ),
  ];

  group('FixNumeralSymbolsRule', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
