// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. The expected values come from running Virastar (npm 0.22.1) with
// only the matching option enabled (see tool/virastar_reference.js), except
// where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = CollapseLineBreaksRule();

  const cases = <(String, String, String)>[
    ('three line breaks become two', 'a\n\n\nb', 'a\n\nb'),
    ('a spaces-only line is removed', 'a\n \nb', 'a\n\nb'),
    ('a ZWNJ-only line is removed', 'a\n\u200C\nb', 'a\n\nb'),
    ('five line breaks become two', 'a\n\n\n\n\nb', 'a\n\nb'),
    ('a single line break is kept', 'a\nb', 'a\nb'),
    ('one blank line is kept', 'a\n\nb', 'a\n\nb'),
    ('spaces around a whitespace-only line', 'a \n \n b', 'a \n\n b'),
    ('leading line breaks', '\n\n\nabc', '\n\nabc'),
    ('trailing line breaks', 'abc\n\n\n', 'abc\n\n'),
    (
      'space and no-break space between line breaks',
      'a\n \u00A0 \nb',
      'a\n\nb'
    ),
    (
      'Windows line endings leave a stray carriage return',
      'a\r\n\r\nb',
      'a\r\n\nb'
    ),
    ('indentation after a single line break is kept', 'a\n  b', 'a\n  b'),
    (
      'several separate stretches',
      'line1\n\n\nline2\n\n\n\nline3',
      'line1\n\nline2\n\nline3'
    ),
    ('trailing spaces-only line', 'abc\n \n', 'abc\n\n'),
    ('a line break then spaces at the end is kept', 'abc\n  ', 'abc\n  '),
    ('indented start then blank lines', '  \n \nb', '  \n\nb'),
    ('empty string', '', ''),
  ];

  group('CollapseLineBreaksRule', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
