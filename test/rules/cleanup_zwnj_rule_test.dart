// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. Virastar runs this and CleanupZwnjLateRule as one option; the expected values here are
// checked by running both and comparing with Virastar (npm 0.22.1) exactly.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const cases0 = <(String, String, String)>[
    (
      'several ZWNJs become one',
      '\u0645\u06CC\u200C\u200C\u0631\u0648\u062F',
      '\u0645\u06CC\u200C\u0631\u0648\u062F'
    ),
    ('ZWNJ next to a Latin letter is removed', 'a\u200Cb', 'ab'),
    (
      'ZWNJ before a space is removed',
      '\u0633\u0644\u0627\u0645\u200C \u062F\u0646\u06CC\u0627',
      '\u0633\u0644\u0627\u0645 \u062F\u0646\u06CC\u0627'
    ),
    (
      'ZWNJ at the start of the text is removed',
      '\u200C\u0633\u0644\u0627\u0645',
      '\u0633\u0644\u0627\u0645'
    ),
    (
      'ZWNJ at the end of the text is removed',
      '\u0633\u0644\u0627\u0645\u200C',
      '\u0633\u0644\u0627\u0645'
    ),
    (
      'ZWNJ before a line break is removed',
      '\u0633\u0644\u0627\u0645\u200C\n\u062F\u0646\u06CC\u0627',
      '\u0633\u0644\u0627\u0645\n\u062F\u0646\u06CC\u0627'
    ),
    (
      'a ZWNJ between joining letters is kept',
      '\u06A9\u062A\u0627\u0628\u200C\u0647\u0627',
      '\u06A9\u062A\u0627\u0628\u200C\u0647\u0627'
    ),
    ('ZWNJ between digits is removed', '\u06F1\u200C\u06F2', '\u06F1\u06F2'),
    (
      'a soft hyphen becomes a ZWNJ',
      '\u0633\u0644\u0627\u0645\u00AD\u062F\u0646\u06CC\u0627',
      '\u0633\u0644\u0627\u0645\u200C\u062F\u0646\u06CC\u0627'
    ),
    (
      'a not sign becomes a ZWNJ',
      '\u0633\u0644\u0627\u0645\u00AC\u062F\u0646\u06CC\u0627',
      '\u0633\u0644\u0627\u0645\u200C\u062F\u0646\u06CC\u0627'
    ),
    (
      'ZWNJ after a non-joining letter',
      '\u062F\u0648\u0631\u200C\u062A\u0631',
      '\u062F\u0648\u0631\u200C\u062A\u0631'
    ),
    (
      'ZWNJ after alef',
      '\u062F\u0627\u0646\u0627\u200C\u0647\u0627',
      '\u062F\u0627\u0646\u0627\u200C\u0647\u0627'
    ),
    (
      'a ZWNJ in a verb is kept',
      '\u0645\u06CC\u200C\u0631\u0648\u0645',
      '\u0645\u06CC\u200C\u0631\u0648\u0645'
    ),
    (
      'ZWNJ before a Persian comma is removed',
      '\u0633\u0644\u0627\u0645\u200C\u060C',
      '\u0633\u0644\u0627\u0645\u060C'
    ),
    (
      'ZWNJ after vav',
      '\u0627\u0648\u200C\u0631\u0641\u062A',
      '\u0627\u0648\u200C\u0631\u0641\u062A'
    ),
    ('only a ZWNJ', '\u200C', ''),
    ('ZWNJ between spaces', 'a \u200C b', 'a  b'),
    (
      'ZWNJ at the start of a line',
      '\u0633\u0644\u0627\u0645\n\u200C\u062F\u0646\u06CC\u0627',
      '\u0633\u0644\u0627\u0645\n\u062F\u0646\u06CC\u0627'
    ),
    (
      'three ZWNJs at the end',
      '\u0633\u0644\u0627\u0645\u200C\u200C\u200C',
      '\u0633\u0644\u0627\u0645'
    ),
    ('ZWNJ before a dot', 'x\u200C.', 'x.'),
    (
      'ZWNJ inside brackets',
      '(\u200C\u0633\u0644\u0627\u0645\u200C)',
      '(\u0633\u0644\u0627\u0645)'
    ),
    (
      'ZWNJ before a kashida',
      '\u06A9\u062A\u0627\u0628\u200C\u0640',
      '\u06A9\u062A\u0627\u0628\u0640'
    ),
    (
      'ZWNJ after a kashida',
      '\u0640\u200C\u06A9\u062A\u0627\u0628',
      '\u0640\u06A9\u062A\u0627\u0628'
    ),
    (
      'a plural with ZWNJ',
      '\u062E\u0627\u0646\u0647\u200C\u06CC',
      '\u062E\u0627\u0646\u0647\u200C\u06CC'
    ),
    ('ZWNJ between beh and alef', '\u0628\u200C\u0627', '\u0628\u200C\u0627'),
    ('ZWNJ between zay and beh', '\u0632\u200C\u0628', '\u0632\u200C\u0628'),
    ('ZWNJ between kaf and alef', '\u06A9\u200C\u0627', '\u06A9\u200C\u0627'),
  ];

  group('CleanupZwnjRule', () {
    const rule = CleanupZwnjRule();
    for (final (name, input, expected) in cases0) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
