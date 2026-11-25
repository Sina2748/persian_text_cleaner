// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. Expected values come from Virastar (GitHub master, which has the code-block and
// inline-code options that the npm release 0.22.1 lacks) with only the matching
// option enabled, except where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = FixDigitsRule(arabic: false, skipOrderedListNumbers: true);

  const cases = <(String, String, String)>[
    (
      'differs from Virastar (it converts a marker on the first line): a list that starts the text',
      '1. one\n2. two',
      '1. one\n2. two'
    ),
    ('a marker after a blank line', '\n1. a', '\n1. a'),
    ('a two-digit marker', 'x\n10. b', 'x\n10. b'),
    ('an indented marker is converted', '  1. a', '  \u06F1. a'),
    ('a decimal number is converted', '1.5 x', '\u06F1.\u06F5 x'),
    ('a marker in the middle of a line is converted', 'a 1. b', 'a \u06F1. b'),
    (
      'differs from Virastar (it converts a marker on the first line): only a marker',
      '1.',
      '1.'
    ),
    (
      'differs from Virastar (it converts a marker on the first line): several markers in a line',
      '1. 2. 3.',
      '1. \u06F2. \u06F3.'
    ),
    (
      'differs from Virastar (it converts a marker on the first line): markers after a blank line',
      '3. a\n\n4. b',
      '3. a\n\n4. b'
    ),
    ('a marker after an indented line break', 'a\n 1. b', 'a\n \u06F1. b'),
  ];

  group('FixDigitsRule with skipOrderedListNumbers', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
