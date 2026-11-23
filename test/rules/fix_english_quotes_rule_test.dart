// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. The expected values come from running Virastar (npm 0.22.1) with
// only the matching option enabled (see tool/virastar_reference.js), except
// where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = FixEnglishQuotesRule();

  const cases = <(String, String, String)>[
    (
      'double quotes',
      '"\u0633\u0644\u0627\u0645"',
      '\u00AB\u0633\u0644\u0627\u0645\u00BB'
    ),
    (
      'single quotes',
      '\'\u0633\u0644\u0627\u0645\'',
      '\u00AB\u0633\u0644\u0627\u0645\u00BB'
    ),
    ('backticks', '`x`', '\u00ABx\u00BB'),
    (
      'double quotes inside a sentence',
      '\u0627\u0648 \u06AF\u0641\u062A "\u0633\u0644\u0627\u0645" \u0648 \u0631\u0641\u062A',
      '\u0627\u0648 \u06AF\u0641\u062A \u00AB\u0633\u0644\u0627\u0645\u00BB \u0648 \u0631\u0641\u062A'
    ),
    (
      'apostrophes pair up (a known hazard)',
      'it\'s a dog\'s life',
      'it\u00ABs a dog\u00BBs life'
    ),
    ('two quoted words', '"a" "b"', '\u00ABa\u00BB \u00ABb\u00BB'),
    ('an empty pair is kept', '""', '""'),
    ('an unpaired quote', '"x', '"x'),
    (
      'doubled quote marks',
      '""\u0633\u0644\u0627\u0645""',
      '\u00AB\u0633\u0644\u0627\u0645\u00BB'
    ),
    ('a pair across lines is kept', '"a\nb"', '"a\nb"'),
    (
      'single quoted words',
      '\'a\' \u0648 \'b\'',
      '\u00ABa\u00BB \u0648 \u00ABb\u00BB'
    ),
    (
      'single quotes glued to letters',
      '\u0628\'\u0627\u0644\u0641\'\u0628',
      '\u0628\u00AB\u0627\u0644\u0641\u00BB\u0628'
    ),
  ];

  group('FixEnglishQuotesRule', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
