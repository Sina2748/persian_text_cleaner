// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. Expected values come from Virastar (npm 0.22.1) with only the matching option enabled (see
// tool/virastar_reference.js), except where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = FixMiscSpacingRule();

  const cases = <(String, String, String)>[
    ('honorific \u0635', 'a (\u0635) b', 'a(\u0635) b'),
    ('honorific \u0639\u062C', 'a (\u0639\u062C)', 'a(\u0639\u062C)'),
    ('honorific \u0633', 'a (\u0633)', 'a(\u0633)'),
    ('honorific \u0639', 'a (\u0639)', 'a(\u0639)'),
    ('honorific \u0631\u0647', 'a (\u0631\u0647)', 'a(\u0631\u0647)'),
    ('bracketed English number', 'a [12] b', 'a[12] b'),
    ('bracketed Persian number', 'a [\u06F1\u06F2]', 'a[\u06F1\u06F2]'),
    ('bracketed letter is kept', 'a [x]', 'a [x]'),
    ('two spaces before a honorific', 'a  (\u0635)', 'a (\u0635)'),
    ('honorific at the start', '(\u0635)', '(\u0635)'),
    ('other parenthesised word is kept', 'a (ab)', 'a (ab)'),
  ];

  group('FixMiscSpacingRule', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
