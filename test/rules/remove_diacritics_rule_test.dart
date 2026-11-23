// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. The expected values come from running Virastar (npm 0.22.1) with
// only the matching option enabled (see tool/virastar_reference.js), except
// where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = RemoveDiacriticsRule();

  const cases = <(String, String, String)>[
    (
      'all diacritics are removed from a name',
      '\u0645\u064F\u062D\u064E\u0645\u064E\u0651\u062F',
      '\u0645\u062D\u0645\u062F'
    ),
    (
      'diacritics removed from a word',
      '\u0633\u064E\u0644\u0627\u0645',
      '\u0633\u0644\u0627\u0645'
    ),
    (
      'text without diacritics',
      '\u0633\u0644\u0627\u0645',
      '\u0633\u0644\u0627\u0645'
    ),
    ('Latin text', 'hello', 'hello'),
    ('repeated shadda', '\u0628\u0651\u0651', '\u0628'),
    ('empty string', '', ''),
    (
      'all eight diacritics',
      '\u064B\u064C\u064D\u064E\u064F\u0650\u0651\u0652',
      ''
    ),
    ('space around a diacritic is kept', 'a \u064E b', 'a  b'),
  ];

  group('RemoveDiacriticsRule', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
