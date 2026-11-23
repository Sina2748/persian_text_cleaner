// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. The expected values come from running Virastar (npm 0.22.1) with
// only the matching option enabled (see tool/virastar_reference.js), except
// where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = CleanupKashidasRule();

  const cases = <(String, String, String)>[
    (
      'kashidas inside a word are removed',
      '\u06A9\u0640\u062A\u0640\u0627\u0628',
      '\u06A9\u062A\u0627\u0628'
    ),
    (
      'kashida between Persian digits',
      '\u06F1\u06F2\u0640\u06F1\u06F3',
      '\u06F1\u06F2\u2013\u06F1\u06F3'
    ),
    ('kashida between English digits', '12\u064013', '12\u201313'),
    ('kashida before a dot is kept', 'a\u0640.', 'a\u0640.'),
    ('kashida after a dot is kept', 'a.\u0640b', 'a.\u0640b'),
    ('only a kashida', '\u0640', '\u0640'),
    ('kashida at the start of a word', '\u0640\u0628', '\u0640\u0628'),
    ('kashida at the end of the text is kept', '\u0628\u0640', '\u0628\u0640'),
    (
      'kashida at the end of a word before a space is kept',
      '\u0628\u0640 \u0628',
      '\u0628\u0640 \u0628'
    ),
    (
      'several kashidas before a dot are shortened to one',
      '\u0628\u0640\u0640\u0640\u0640.',
      '\u0628\u0640.'
    ),
    ('kashida between spaces', '\u0628 \u0640 \u0628', '\u0628 \u0640 \u0628'),
    (
      'kashidas between digits are replaced',
      '\u0640\u0640\u0640\u06F1\u0640\u0640\u0640\u06F2',
      '\u0640\u06F1\u2013\u06F2'
    ),
    (
      'several kashidas before a space are shortened to one',
      '\u0628\u0640\u0640 \u0628',
      '\u0628\u0640 \u0628'
    ),
  ];

  group('CleanupKashidasRule', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
