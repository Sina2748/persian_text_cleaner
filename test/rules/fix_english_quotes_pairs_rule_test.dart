// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. The expected values come from running Virastar (npm 0.22.1) with
// only the matching option enabled (see tool/virastar_reference.js), except
// where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = FixEnglishQuotesPairsRule();

  const cases = <(String, String, String)>[
    (
      'a quoted word',
      '\u201C\u0633\u0644\u0627\u0645\u201D',
      '\u00AB\u0633\u0644\u0627\u0645\u00BB'
    ),
    (
      'a quote inside a sentence',
      '\u0627\u0648 \u06AF\u0641\u062A \u201C\u0633\u0644\u0627\u0645\u201D \u0648 \u0631\u0641\u062A',
      '\u0627\u0648 \u06AF\u0641\u062A \u00AB\u0633\u0644\u0627\u0645\u00BB \u0648 \u0631\u0641\u062A'
    ),
    (
      'two quoted words',
      '\u201Ca\u201D \u201Cb\u201D',
      '\u00ABa\u00BB \u00ABb\u00BB'
    ),
    ('an unpaired opening quote', '\u201Cx', '\u201Cx'),
    ('an unpaired closing quote', 'x\u201D', 'x\u201D'),
    ('an empty pair is kept', '\u201C\u201D', '\u201C\u201D'),
    ('a pair across lines is kept', '\u201Ca\nb\u201D', '\u201Ca\nb\u201D'),
  ];

  group('FixEnglishQuotesPairsRule', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
