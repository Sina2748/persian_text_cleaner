// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. Virastar runs CleanupZwnjRule and this rule as one option; the inputs here were also
// checked by running both and comparing with Virastar (npm 0.22.1) exactly.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const cases0 = <(String, String, String)>[
    (
      'ZWNJ after alef',
      '\u062F\u0627\u0646\u0627\u200C\u0647\u0627',
      '\u062F\u0627\u0646\u0627\u0647\u0627'
    ),
    (
      'ZWNJ after reh',
      '\u062F\u0648\u0631\u200C\u062A\u0631',
      '\u062F\u0648\u0631\u062A\u0631'
    ),
    (
      'ZWNJ after vav',
      '\u0627\u0648\u200C\u0631\u0641\u062A',
      '\u0627\u0648\u0631\u0641\u062A'
    ),
    (
      'ZWNJ after dal',
      '\u0645\u062F\u062F\u200C\u06A9\u0627\u0631',
      '\u0645\u062F\u062F\u06A9\u0627\u0631'
    ),
    ('ZWNJ after zal', '\u0630\u200C\u0628', '\u0630\u0628'),
    (
      'ZWNJ after zeh and zheh',
      '\u0632\u200C\u0628 \u0698\u200C\u0628',
      '\u0632\u0628 \u0698\u0628'
    ),
    ('ZWNJ after alef with madda', '\u0622\u200C\u0628', '\u0622\u0628'),
    (
      'ZWNJ after hamza on vav',
      '\u0645\u0624\u200C\u0645\u0646',
      '\u0645\u0624\u0645\u0646'
    ),
    (
      'ZWNJ after teh marbuta',
      '\u0631\u062D\u0645\u0629\u200C\u0627\u0644\u0644\u0647',
      '\u0631\u062D\u0645\u0629\u0627\u0644\u0644\u0647'
    ),
    (
      'ZWNJ after a joining letter is kept',
      '\u06A9\u062A\u0627\u0628\u200C\u0647\u0627',
      '\u06A9\u062A\u0627\u0628\u200C\u0647\u0627'
    ),
    (
      'ZWNJ after yeh is kept',
      '\u0645\u06CC\u200C\u0631\u0648\u0645',
      '\u0645\u06CC\u200C\u0631\u0648\u0645'
    ),
    (
      'ZWNJ after a Persian comma',
      '\u0633\u0644\u0627\u0645\u060C\u200C\u062F\u0646\u06CC\u0627',
      '\u0633\u0644\u0627\u0645\u060C\u062F\u0646\u06CC\u0627'
    ),
    ('ZWNJ after a colon', 'a:\u200Cb', 'a:b'),
    (
      'ZWNJ after a guillemet',
      '\u00AB\u200C\u0633\u0644\u0627\u0645\u00BB\u200C\u062F\u0646\u06CC\u0627',
      '\u00AB\u0633\u0644\u0627\u0645\u00BB\u062F\u0646\u06CC\u0627'
    ),
    ('ZWNJ after a kashida', '\u0640\u200C\u0628', '\u0640\u0628'),
    ('ZWNJ after a hyphen', 'a-\u200Cb', 'a-b'),
    ('ZWNJ after an equals sign', 'a=\u200Cb', 'a=b'),
    ('ZWNJ after a bar', 'a|\u200Cb', 'a|b'),
    ('ZWNJ after a dollar sign', '\$\u200C5', '\$5'),
    (
      'no ZWNJ',
      '\u0633\u0644\u0627\u0645 \u062F\u0646\u06CC\u0627',
      '\u0633\u0644\u0627\u0645 \u062F\u0646\u06CC\u0627'
    ),
  ];

  group('CleanupZwnjLateRule', () {
    const rule = CleanupZwnjLateRule();
    for (final (name, input, expected) in cases0) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
