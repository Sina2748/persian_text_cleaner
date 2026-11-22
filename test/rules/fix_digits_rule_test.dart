// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. The expected values come from running Virastar (npm 0.22.1) with
// only the matching option enabled (see tool/virastar_reference.js), except
// where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const cases = <(String, String, String)>[
    (
      'English digits after a Persian word',
      '\u0633\u0644\u0627\u0645 123',
      '\u0633\u0644\u0627\u0645 \u06F1\u06F2\u06F3'
    ),
    (
      'Arabic-Indic digits',
      '\u0633\u0627\u0644 \u0662\u0660\u0662\u0664',
      '\u0633\u0627\u0644 \u06F2\u06F0\u06F2\u06F4'
    ),
    ('word with a run of Latin letters is skipped', 'abc123', 'abc123'),
    ('a single Latin letter does not block conversion', 'a1', 'a\u06F1'),
    (
      'hyphenated Latin word is skipped, number after it is converted',
      'user-name 12',
      'user-name \u06F1\u06F2'
    ),
    ('label with a colon', 'ID: 123', 'ID: \u06F1\u06F2\u06F3'),
    ('printf directive word is skipped', '%d items 5', '%d items \u06F5'),
    (
      'Persian digits stay as they are',
      '\u06F1\u06F2\u06F3',
      '\u06F1\u06F2\u06F3'
    ),
    (
      'comma between digits is not touched here',
      '1,000',
      '\u06F1,\u06F0\u06F0\u06F0'
    ),
    ('digits inside parentheses', '(12)', '(\u06F1\u06F2)'),
    ('zero maps to the Persian zero', '0', '\u06F0'),
    ('numeric HTML entity is skipped', '&#123; 45', '&#123; \u06F4\u06F5'),
    ('numbered lines', '1. one\n2. two', '\u06F1. one\n\u06F2. two'),
    (
      'Latin word then Persian conjunction',
      'ab 12 \u0648 34',
      'ab \u06F1\u06F2 \u0648 \u06F3\u06F4'
    ),
    (
      'digits glued to a Persian word',
      '\u0633\u0644\u0627\u0645123',
      '\u0633\u0644\u0627\u0645\u06F1\u06F2\u06F3'
    ),
    ('Persian digit glued to a Latin letter', 'x\u06F1 5', 'x\u06F1 \u06F5'),
    (
      'version-like word with one letter',
      'v2 release 3',
      'v\u06F2 release \u06F3'
    ),
    ('underscore word is skipped', 'a_b 7', 'a_b \u06F7'),
    ('digits inside guillemets', '\u00AB12\u00BB', '\u00AB\u06F1\u06F2\u00BB'),
    (
      'Arabic-Indic digits after Latin letters',
      'ab\u0661\u0662',
      'ab\u06F1\u06F2'
    ),
    (
      'Arabic-Indic digits after a Latin word',
      'abc \u0661\u0662',
      'abc \u06F1\u06F2'
    ),
    ('printf width directive is skipped', '%5d 3', '%5d \u06F3'),
    ('printf precision directive is skipped', '%.2f 3', '%.2f \u06F3'),
    ('printf positional directive is skipped', '%1\$s 4', '%1\$s \u06F4'),
    ('letter, digit, letter is converted', 'a1b', 'a\u06F1b'),
    ('double hyphen counts as a run and blocks conversion', '10--20', '10--20'),
    (
      'ISO-like date is converted',
      '2024-01-05',
      '\u06F2\u06F0\u06F2\u06F4-\u06F0\u06F1-\u06F0\u06F5'
    ),
    ('quoted number', '"12"', '"\u06F1\u06F2"'),
    ('letter and digit inside parentheses', '(a1)', '(a\u06F1)'),
    ('Q3', 'Q3', 'Q\u06F3'),
    ('3D', '3D', '\u06F3D'),
    ('COVID-19 is skipped', 'COVID-19', 'COVID-19'),
    ('iPhone15 is skipped', 'iPhone15', 'iPhone15'),
    ('x-1 is skipped', 'x-1', 'x-1'),
    ('H2O is converted (no run of letters)', 'H2O', 'H\u06F2O'),
    (
      'digit between Persian words',
      '\u062A\u0627 2 \u0633\u0627\u0639\u062A',
      '\u062A\u0627 \u06F2 \u0633\u0627\u0639\u062A'
    ),
    (
      'price after a colon',
      '\u0642\u06CC\u0645\u062A: 1500 \u062A\u0648\u0645\u0627\u0646',
      '\u0642\u06CC\u0645\u062A: \u06F1\u06F5\u06F0\u06F0 \u062A\u0648\u0645\u0627\u0646'
    ),
    (
      'decimal point is left for a later rule',
      '\u0646\u0633\u062E\u0647 2.0',
      '\u0646\u0633\u062E\u0647 \u06F2.\u06F0'
    ),
    (
      'no-break space separates words',
      '12\u00A034',
      '\u06F1\u06F2\u00A0\u06F3\u06F4'
    ),
    (
      'mixed Arabic-Indic and English digits',
      '\u0661\u0662 \u0648 12',
      '\u06F1\u06F2 \u0648 \u06F1\u06F2'
    ),
    ('digit on its own line', 'a\n1', 'a\n\u06F1'),
    ('ZWNJ between digits', '1\u200C2', '\u06F1\u200C\u06F2'),
  ];

  const arabicOnlyCases = <(String, String, String)>[
    (
      'Arabic-Indic digits only',
      '\u0633\u0627\u0644 \u0662\u0660\u0662\u0664',
      '\u0633\u0627\u0644 \u06F2\u06F0\u06F2\u06F4'
    ),
    (
      'Arabic-Indic digits after Latin letters',
      'ab\u0661\u0662',
      'ab\u06F1\u06F2'
    ),
    ('English digits are left alone', '12 \u0661\u0662', '12 \u06F1\u06F2'),
  ];

  const englishOnlyCases = <(String, String, String)>[
    (
      'Arabic-Indic digits are left alone',
      '\u0633\u0627\u0644 \u0662\u0660\u0662\u0664',
      '\u0633\u0627\u0644 \u0662\u0660\u0662\u0664'
    ),
    (
      'English digits converted, Arabic-Indic left alone',
      '12 \u0661\u0662',
      '\u06F1\u06F2 \u0661\u0662'
    ),
    ('English digits after a Latin word', 'abc 12', 'abc \u06F1\u06F2'),
  ];

  group('FixDigitsRule', () {
    const rule = FixDigitsRule();
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }

    group('with only Arabic-Indic digits enabled', () {
      const arabicOnlyRule = FixDigitsRule(english: false);
      for (final (name, input, expected) in arabicOnlyCases) {
        test(name, () => expect(arabicOnlyRule.apply(input), expected));
      }
    });

    group('with only English digits enabled', () {
      const englishOnlyRule = FixDigitsRule(arabic: false);
      for (final (name, input, expected) in englishOnlyCases) {
        test(name, () => expect(englishOnlyRule.apply(input), expected));
      }
    });

    test('with both kinds disabled the text is unchanged', () {
      const noOp = FixDigitsRule(arabic: false, english: false);
      expect(noOp.apply('12 \u0661\u0662'), '12 \u0661\u0662');
    });
  });
}
