// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. The expected values come from running Virastar (npm 0.22.1) with
// only the matching option enabled (see tool/virastar_reference.js), except
// where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = FixArabicLettersRule();

  const cases = <(String, String, String)>[
    (
      'Arabic kaf (U+0643) becomes Persian kaf',
      '\u0643\u062A\u0627\u0628',
      '\u06A9\u062A\u0627\u0628'
    ),
    (
      'Arabic yeh (U+064A) becomes Persian yeh',
      '\u0639\u0644\u064A',
      '\u0639\u0644\u06CC'
    ),
    (
      'swash kaf (U+06AA) becomes Persian kaf',
      '\u06AA\u062A\u0627\u0628',
      '\u06A9\u062A\u0627\u0628'
    ),
    (
      'yeh barree (U+06D2) becomes Persian yeh',
      '\u0646\u0627\u0645\u06D2',
      '\u0646\u0627\u0645\u06CC'
    ),
    ('alef maksura (U+0649) becomes Persian yeh', '\u0649', '\u06CC'),
    ('Pashto yeh (U+06CD) becomes Persian yeh', '\u06CD', '\u06CC'),
    ('Uyghur e (U+06D0) becomes Persian yeh', '\u06D0', '\u06CC'),
    ('heh goal (U+06C1) becomes heh', '\u06C1', '\u0647'),
    ('Kurdish ae (U+06D5) becomes heh', '\u06D5', '\u0647'),
    (
      'heh doachashmee (U+06BE) is left alone, as in Virastar',
      '\u06BE',
      '\u06BE'
    ),
    (
      'replaces letters inside a sentence',
      '\u0643\u062A\u0627\u0628\u0647\u0627 \u0648 \u064A\u06A9',
      '\u06A9\u062A\u0627\u0628\u0647\u0627 \u0648 \u06CC\u06A9'
    ),
    ('leaves Latin text alone', 'hello world', 'hello world'),
    ('leaves the empty string alone', '', ''),
    (
      'leaves already-correct Persian alone',
      '\u06A9\u062A\u0627\u0628 \u0641\u0627\u0631\u0633\u06CC',
      '\u06A9\u062A\u0627\u0628 \u0641\u0627\u0631\u0633\u06CC'
    ),
  ];

  group('FixArabicLettersRule', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
