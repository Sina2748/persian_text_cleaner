// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. The expected values come from running Virastar (npm 0.22.1) with
// only the matching option enabled (see tool/virastar_reference.js), except
// where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = FixDashesRule();

  const cases = <(String, String, String)>[
    ('two dashes become an en dash', 'a--b', 'a\u2013b'),
    ('three dashes become an em dash', 'a---b', 'a\u2014b'),
    ('four dashes become an em dash and a hyphen', 'a----b', 'a\u2014-b'),
    ('five dashes', 'a-----b', 'a\u2014\u2013b'),
    ('six dashes', 'a------b', 'a\u2014\u2014b'),
    ('a single hyphen is kept', 'a-b', 'a-b'),
    ('only two dashes', '--', '\u2013'),
    ('only three dashes', '---', '\u2014'),
    ('dashes between spaces', 'x -- y', 'x \u2013 y'),
    ('dashes between digits', '1--2', '1\u20132'),
    ('empty string', '', ''),
  ];

  group('FixDashesRule', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
