// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. The expected values come from running Virastar (npm 0.22.1) with
// only the matching option enabled (see tool/virastar_reference.js), except
// where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = NormalizeEllipsisRule();

  const cases = <(String, String, String)>[
    ('repeated ellipses become one', 'a\u2026\u2026b', 'a\u2026 b'),
    ('spaces before are reduced to one', 'a   \u2026b', 'a \u2026 b'),
    ('a space is added after', 'a\u2026b', 'a\u2026 b'),
    ('one space after is kept', 'a\u2026 b', 'a\u2026 b'),
    ('ellipsis at the end of the text', 'a\u2026', 'a\u2026'),
    ('several spaces after become one', 'a\u2026   b', 'a\u2026 b'),
    ('one space before and none after', 'a \u2026b', 'a \u2026 b'),
    ('only an ellipsis', '\u2026', '\u2026'),
    ('ZWNJ after becomes a space', 'a\u2026\u200Cb', 'a\u2026 b'),
    ('tab after becomes a space', 'a\u2026\tb', 'a\u2026 b'),
    ('ellipsis before a closing guillemet', 'a\u2026\u00BB', 'a\u2026 \u00BB'),
    ('ellipsis before a Persian comma', 'a\u2026\u060C', 'a\u2026 \u060C'),
    ('trailing space at the end of the text', 'a\u2026 ', 'a\u2026'),
    ('trailing spaces at the end of the text', 'a\u2026  ', 'a\u2026'),
    (
      'differs from Virastar: ellipsis before a line break',
      'a\u2026\nb',
      'a\u2026\nb'
    ),
    (
      'differs from Virastar: space after an ellipsis before a line break',
      'a\u2026 \nb',
      'a\u2026\nb'
    ),
    (
      'differs from Virastar: several ellipses in one text',
      'a   \u2026  b   \u2026   c',
      'a \u2026 b \u2026 c'
    ),
    (
      'differs from Virastar: two ellipses without spaces',
      'a\u2026b\u2026c',
      'a\u2026 b\u2026 c'
    ),
  ];

  group('NormalizeEllipsisRule', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
