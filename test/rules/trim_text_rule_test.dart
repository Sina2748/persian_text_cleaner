// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. The expected values come from running Virastar (npm 0.22.1) with
// only the matching option enabled (see tool/virastar_reference.js), except
// where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = TrimTextRule();

  const cases = <(String, String, String)>[
    ('spaces at both ends', '  abc  ', 'abc'),
    ('line breaks at both ends', '\n\nabc\n\n', 'abc'),
    ('ZWNJ at both ends', '\u200Cabc\u200C', 'abc'),
    ('direction marks at both ends', '\u200Eabc\u200F', 'abc'),
    ('indentation after a line break', 'a\n   b', 'a\nb'),
    (
      'tab, ZWNJ and no-break space after a line break',
      'a\n\t\u200C\u00A0b',
      'a\nb'
    ),
    ('trailing spaces before a line break are kept', 'a   \nb', 'a   \nb'),
    ('empty string', '', ''),
    ('spaces around a line break', 'a \n b \n', 'a \nb'),
    ('no-break spaces at both ends', '\u00A0abc\u00A0', 'abc'),
    ('indentation after blank lines', 'a\n\n  b', 'a\n\nb'),
    ('inner spaces are kept', '  a  b  ', 'a  b'),
    ('byte order mark at the start', '\uFEFFabc', 'abc'),
    ('indentation after several blank lines', 'a\n\n\n  b', 'a\n\n\nb'),
    ('spaces and line breaks around a word', ' \n x \n ', 'x'),
    ('differs from Virastar: whitespace-only text becomes empty', '   ', ''),
  ];

  group('TrimTextRule', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
