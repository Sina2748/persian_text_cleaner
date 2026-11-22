// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. The expected values come from running Virastar (npm 0.22.1) with
// only the matching option enabled (see tool/virastar_reference.js), except
// where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = CollapseSpacesRule();

  const cases = <(String, String, String)>[
    ('two spaces become one', 'a  b', 'a b'),
    ('long runs become one space', 'a   b    c', 'a b c'),
    (
      'two trailing spaces before a line break are kept (Markdown hard break)',
      'a  \nb',
      'a  \nb'
    ),
    (
      'runs between Persian words',
      '\u0633\u0644\u0627\u0645   \u062F\u0646\u06CC\u0627',
      '\u0633\u0644\u0627\u0645 \u062F\u0646\u06CC\u0627'
    ),
    ('leading run at the start of the text', '   abc', ' abc'),
    ('indentation after a line break collapses', '\n    x', '\n x'),
    ('tabs are not touched', 'a\t\tb', 'a\t\tb'),
    ('single spaces around a ZWNJ are not touched', 'a \u200C b', 'a \u200C b'),
    ('single spaces are not touched', 'a b', 'a b'),
    (
      'differs from Virastar: trailing run at the end of the text becomes one space',
      'a    ',
      'a '
    ),
    (
      'differs from Virastar: run before a line break is kept whole',
      'a   \nb',
      'a   \nb'
    ),
    (
      'differs from Virastar: spaces-only line is kept whole',
      'a\n   \nb',
      'a\n   \nb'
    ),
    ('empty string', '', ''),
  ];

  group('CollapseSpacesRule', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
