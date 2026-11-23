// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. The expected values come from running Virastar (npm 0.22.1) with
// only the matching option enabled (see tool/virastar_reference.js), except
// where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = FixQuestionMarkRule();

  const cases = <(String, String, String)>[
    (
      'question mark after a Persian word',
      '\u0686\u0637\u0648\u0631\u06CC?',
      '\u0686\u0637\u0648\u0631\u06CC\u061F'
    ),
    ('a lone question mark', '?', '\u061F'),
    ('question mark after one letter', 'a?', 'a\u061F'),
    ('question mark after a Latin word is protected', 'ab?', 'ab?'),
    (
      'two questions',
      '\u0633\u0644\u0627\u0645? \u062E\u0648\u0628\u06CC?',
      '\u0633\u0644\u0627\u0645\u061F \u062E\u0648\u0628\u06CC\u061F'
    ),
    ('a URL is protected', 'https://x.com?a=1', 'https://x.com?a=1'),
    ('printf directive is protected', '%d?', '%d?'),
    ('two question marks', '??', '\u061F\u061F'),
    ('question mark inside a short word', 'a?b', 'a\u061Fb'),
  ];

  group('FixQuestionMarkRule', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
