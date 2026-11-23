// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. The expected values come from running Virastar (npm 0.22.1) with
// only the matching option enabled (see tool/virastar_reference.js), except
// where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = NormalizeLineEndingsRule();

  const cases = <(String, String, String)>[
    ('Windows line ending becomes a line feed', 'a\r\nb', 'a\nb'),
    ('old Mac line ending becomes a line feed', 'a\rb', 'a\nb'),
    ('a line feed is left alone', 'a\nb', 'a\nb'),
    ('two Windows line endings', 'a\r\n\r\nb', 'a\n\nb'),
    ('a line feed followed by a carriage return', 'a\n\rb', 'a\n\nb'),
    ('text without line breaks', 'no breaks', 'no breaks'),
    ('empty string', '', ''),
    ('Windows line ending at the end', 'a\r\n', 'a\n'),
    ('Windows line ending at the start', '\r\na', '\na'),
    ('differs from Virastar: a lone carriage return is converted', '\r', '\n'),
    (
      'differs from Virastar: whitespace-only text is still converted',
      '\r\r\n',
      '\n\n'
    ),
  ];

  group('NormalizeLineEndingsRule', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
