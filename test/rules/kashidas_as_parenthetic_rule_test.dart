// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. The expected values come from running Virastar (npm 0.22.1) with
// only the matching option enabled (see tool/virastar_reference.js), except
// where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = KashidasAsParentheticRule();

  const cases = <(String, String, String)>[
    ('a kashida between spaces', 'a \u0640 b', 'a \u2013 b'),
    ('a long kashida between spaces', 'a \u0640\u0640\u0640 b', 'a \u2013 b'),
    ('a kashida glued to a letter before', 'a\u0640 b', 'a\u2013 b'),
    ('a kashida glued to a letter after', 'a \u0640b', 'a \u2013b'),
    ('only a kashida', '\u0640', '\u2013'),
    ('kashida on its own line', 'a\n\u0640\nb', 'a\n\u2013\nb'),
    ('kashida between spaces only', ' \u0640 ', ' \u2013 '),
    ('a kashida at the end of the text', 'a\u0640', 'a\u2013'),
    ('a kashida at the start of the text', '\u0640b', '\u2013b'),
    ('space then kashida at the end', 'a \u0640', 'a \u2013'),
    ('kashida then space at the start', '\u0640 a', '\u2013 a'),
  ];

  group('KashidasAsParentheticRule', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
