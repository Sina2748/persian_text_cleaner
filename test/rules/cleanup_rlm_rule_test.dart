// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. Expected values come from Virastar (npm 0.22.1) with only the matching option enabled
// (see tool/virastar_reference.js), except where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const cases0 = <(String, String, String)>[
    (
      'RLM after a Persian word becomes a ZWNJ',
      '\u0633\u0644\u0627\u0645\u200F\u062F\u0646\u06CC\u0627',
      '\u0633\u0644\u0627\u0645\u200C\u062F\u0646\u06CC\u0627'
    ),
    ('RLM after a Latin letter is kept', 'a\u200Fb', 'a\u200Fb'),
    (
      'RLM at the start becomes a ZWNJ',
      '\u200F\u0633\u0644\u0627\u0645',
      '\u200C\u0633\u0644\u0627\u0645'
    ),
    (
      'RLM at the end becomes a ZWNJ',
      '\u0633\u0644\u0627\u0645\u200F',
      '\u0633\u0644\u0627\u0645\u200C'
    ),
    ('RLM after a hyphen is kept', 'a-\u200Fb', 'a-\u200Fb'),
    (
      'RLM after a digit becomes a ZWNJ',
      '\u06F1\u200F\u06F2',
      '\u06F1\u200C\u06F2'
    ),
    ('RLM after an underscore is kept', '_\u200Fx', '_\u200Fx'),
    (
      'differs from Virastar: every RLM in a run after Persian text becomes a ZWNJ',
      '\u0633\u0644\u0627\u0645\u200F\u200F\u062F\u0646\u06CC\u0627',
      '\u0633\u0644\u0627\u0645\u200C\u200C\u062F\u0646\u06CC\u0627'
    ),
    ('two RLMs after a Latin letter', 'a\u200F\u200Fb', 'a\u200F\u200Cb'),
  ];

  group('CleanupRlmRule', () {
    const rule = CleanupRlmRule();
    for (final (name, input, expected) in cases0) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
