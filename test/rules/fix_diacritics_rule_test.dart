// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. The expected values come from running Virastar (npm 0.22.1) with
// only the matching option enabled (see tool/virastar_reference.js), except
// where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = FixDiacriticsRule();

  const cases = <(String, String, String)>[
    ('ZWNJ before a fatha is removed', '\u0628\u200C\u064E', '\u0628\u064E'),
    ('repeated shadda becomes one', '\u0628\u0651\u0651', '\u0628\u0651'),
    ('space before a fatha is removed', '\u0628 \u064E', '\u0628\u064E'),
    ('spaces at the start of the text are kept', '  \u064E', '  \u064E'),
    ('repeated fatha becomes one', '\u064E\u064E', '\u064E'),
    ('different diacritics are kept', '\u064E\u0650', '\u064E\u0650'),
    (
      'text without diacritics',
      '\u0633\u064E\u0644\u0627\u0645',
      '\u0633\u064E\u0644\u0627\u0645'
    ),
    (
      'several spaces before a damma',
      '\u0628\u064E  \u064F',
      '\u0628\u064E\u064F'
    ),
    ('several spaces before a shadda', '\u0628   \u0651', '\u0628\u0651'),
    ('Latin text', 'hello', 'hello'),
    ('empty string', '', ''),
    (
      'ZWNJ before each of two diacritics',
      '\u0628\u200C\u064E\u200C\u0650',
      '\u0628\u064E\u0650'
    ),
    ('repeated damma then text', '\u064F\u064F\u064F x', '\u064F x'),
    (
      'differs from Virastar: every ZWNJ right before the diacritic is removed',
      '\u0628\u200C\u200C\u064E',
      '\u0628\u064E'
    ),
  ];

  group('FixDiacriticsRule', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
