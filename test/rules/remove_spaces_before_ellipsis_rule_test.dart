// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. The expected values come from running Virastar (npm 0.22.1) with
// only the matching option enabled (see tool/virastar_reference.js), except
// where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = RemoveSpacesBeforeEllipsisRule();

  const cases = <(String, String, String)>[
    ('a space before is removed', 'a \u2026', 'a\u2026'),
    ('several spaces before are removed', 'a   \u2026', 'a\u2026'),
    ('a tab before is removed', 'a\t\u2026', 'a\u2026'),
    ('no space before', 'a\u2026', 'a\u2026'),
    ('a leading space', ' \u2026', '\u2026'),
    ('two ellipses', 'a \u2026 b \u2026 c', 'a\u2026 b\u2026 c'),
    ('empty string', '', ''),
  ];

  group('RemoveSpacesBeforeEllipsisRule', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
