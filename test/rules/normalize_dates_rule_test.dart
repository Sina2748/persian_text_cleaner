// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. Expected values come from Virastar (npm 0.22.1) with only the matching option enabled (see
// tool/virastar_reference.js), except where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = NormalizeDatesRule();

  const cases = <(String, String, String)>[
    ('day-month-year with dashes', '05-01-2024', '2024/01/05'),
    ('day-month-year with slashes', '5/1/2024', '2024/1/5'),
    (
      'Persian digits',
      '\u06F0\u06F5/\u06F0\u06F1/\u06F2\u06F0\u06F2\u06F4',
      '\u06F2\u06F0\u06F2\u06F4/\u06F0\u06F1/\u06F0\u06F5'
    ),
    (
      'two dates in a sentence',
      '1-2-2024 \u0648 3-4-2025',
      '2024/2/1 \u0648 2025/4/3'
    ),
    ('mixed delimiters are kept', '05-01/2024', '05-01/2024'),
    ('a two-digit year is kept', '05-01-24', '05-01-24'),
    (
      'a three-digit day matches its last two digits',
      '123-01-2024',
      '12024/01/23'
    ),
    ('a date inside text', 'a 05-01-2024 b', 'a 2024/01/05 b'),
    ('a year that is not a date', '1/2/3456', '3456/2/1'),
    ('year first is kept', '1403/01/05', '1403/01/05'),
    ('empty string', '', ''),
  ];

  group('NormalizeDatesRule', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
