// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. The expected values come from running Virastar (npm 0.22.1) with
// only the matching option enabled (see tool/virastar_reference.js), except
// where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = CleanupExtraMarksRule();

  const cases = <(String, String, String)>[
    ('repeated exclamation marks', '\u0686\u06CC!!', '\u0686\u06CC!'),
    (
      'repeated Persian question marks',
      '\u0686\u06CC\u061F\u061F',
      '\u0686\u06CC\u061F'
    ),
    ('repeated English question marks', '\u0686\u06CC??', '\u0686\u06CC?'),
    (
      'exclamation then Persian question mark',
      '\u0686\u06CC!\u061F',
      '\u0686\u06CC\u061F!'
    ),
    (
      'exclamation then English question mark',
      '\u0686\u06CC!?',
      '\u0686\u06CC?!'
    ),
    (
      'space between exclamation and question mark',
      '\u0686\u06CC! \u061F',
      '\u0686\u06CC\u061F!'
    ),
    (
      'question mark, space, exclamation mark',
      '\u0686\u06CC\u061F !',
      '\u0686\u06CC\u061F!'
    ),
    (
      'question mark then exclamation mark is kept',
      '\u0686\u06CC\u061F!',
      '\u0686\u06CC\u061F!'
    ),
    ('spaced marks', '\u0686\u06CC ! \u061F \u061F', '\u0686\u06CC \u061F!'),
    ('only exclamation marks', '!!!!', '!'),
    ('spaced question marks', '\u061F \u061F \u061F', '\u061F'),
    ('a single mark with spaces around', 'a ! b', 'a ! b'),
    ('tab between marks', '\u0686\u06CC!\t?', '\u0686\u06CC?!'),
    ('Latin word', 'ok?!', 'ok?!'),
    ('differs from Virastar: alternating marks', 'a!?!?b', 'a?!b'),
    ('mixed question marks', '\u0686\u06CC\u061F?', '\u0686\u06CC?'),
    (
      'mixed question marks the other way',
      '\u0686\u06CC?\u061F',
      '\u0686\u06CC\u061F'
    ),
  ];

  group('CleanupExtraMarksRule', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
