// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. The expected values come from running Virastar (npm 0.22.1) with
// only the matching option enabled (see tool/virastar_reference.js), except
// where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = FixThreeDotsRule();

  const cases = <(String, String, String)>[
    ('three dots become an ellipsis', 'a...', 'a\u2026'),
    ('four dots become one ellipsis', 'a....', 'a\u2026'),
    ('spaced dots', '. . .', '\u2026'),
    ('spaced dots inside text', 'a. . .b', 'a\u2026b'),
    ('two dots are kept', 'a..b', 'a..b'),
    ('a single dot is kept', 'a.', 'a.'),
    ('only two dots', '..', '..'),
    ('only three dots', '...', '\u2026'),
    ('two spaced dots are kept', '. .', '..'),
    ('dots with spaces around', 'a . . . b', 'a \u2026 b'),
    (
      'ellipsis after a Persian word',
      '\u0648\u0627\u06CC...',
      '\u0648\u0627\u06CC\u2026'
    ),
    ('four spaced dots', 'ab. . . . cd', 'ab\u2026 cd'),
  ];

  group('FixThreeDotsRule', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
