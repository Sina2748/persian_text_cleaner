// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. The expected values come from running Virastar (npm 0.22.1) with
// only the matching option enabled (see tool/virastar_reference.js), except
// where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = FixPunctuationRule();

  const cases = <(String, String, String)>[
    (
      'comma and semicolon in a sentence',
      '\u0633\u0644\u0627\u0645, \u062F\u0646\u06CC\u0627; \u062E\u0648\u0628',
      '\u0633\u0644\u0627\u0645\u060C \u062F\u0646\u06CC\u0627\u061B \u062E\u0648\u0628'
    ),
    ('comma between letters', 'a,b', 'a\u060Cb'),
    ('semicolon between letters', 'a;b', 'a\u061Bb'),
    ('comma between English digits', '1,000', '1\u060C000'),
    ('English words are protected', 'hello, world', 'hello, world'),
    (
      'trailing comma',
      '\u0633\u0644\u0627\u0645,',
      '\u0633\u0644\u0627\u0645\u060C'
    ),
    ('a lone comma', ',', '\u060C'),
    ('a word with a run of Latin letters is protected', 'ab,cd', 'ab,cd'),
    ('printf directive is protected', '%d, 5', '%d, 5'),
    ('mixed commas and semicolons', 'a,;b,;c', 'a\u060C\u061Bb\u060C\u061Bc'),
  ];

  group('FixPunctuationRule', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
