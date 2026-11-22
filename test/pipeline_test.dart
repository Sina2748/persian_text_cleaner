// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. The expected values come from running Virastar (npm 0.22.1) with
// only the matching option enabled (see tool/virastar_reference.js), except
// where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const cleaner = PersianCleaner([
    FixArabicLettersRule(),
    FixDigitsRule(),
    CollapseSpacesRule(),
  ]);

  test('the three rules work together', () {
    expect(
      cleaner.clean('\u0643\u062A\u0627\u0628  \u0661\u0662\u0663   456'),
      '\u06A9\u062A\u0627\u0628 \u06F1\u06F2\u06F3 \u06F4\u06F5\u06F6',
    );
  });

  group('idempotence: cleaning twice equals cleaning once', () {
    const inputs = <String>[
      '\u0643\u062A\u0627\u0628',
      '\u0639\u0644\u064A',
      '\u06AA\u062A\u0627\u0628',
      '\u0646\u0627\u0645\u06D2',
      '\u0649',
      '\u06CD',
      '\u06D0',
      '\u06C1',
      '\u06D5',
      '\u06BE',
      '\u0643\u062A\u0627\u0628\u0647\u0627 \u0648 \u064A\u06A9',
      'hello world',
      '',
      '\u06A9\u062A\u0627\u0628 \u0641\u0627\u0631\u0633\u06CC',
      '\u0633\u0644\u0627\u0645 123',
      '\u0633\u0627\u0644 \u0662\u0660\u0662\u0664',
      'abc123',
      'a1',
      'user-name 12',
      'ID: 123',
      '%d items 5',
      '\u06F1\u06F2\u06F3',
      '1,000',
      '(12)',
      '0',
      '&#123; 45',
      '1. one\n2. two',
      'ab 12 \u0648 34',
      '\u0633\u0644\u0627\u0645123',
      'x\u06F1 5',
      'v2 release 3',
      'a_b 7',
      '\u00AB12\u00BB',
      'ab\u0661\u0662',
      'abc \u0661\u0662',
      '%5d 3',
      '%.2f 3',
      '%1\$s 4',
      'a1b',
      '10--20',
      '2024-01-05',
      '"12"',
      '(a1)',
      'Q3',
      '3D',
      'COVID-19',
      'iPhone15',
      'x-1',
      'H2O',
      '\u062A\u0627 2 \u0633\u0627\u0639\u062A',
      '\u0642\u06CC\u0645\u062A: 1500 \u062A\u0648\u0645\u0627\u0646',
      '\u0646\u0633\u062E\u0647 2.0',
      '12\u00A034',
      '\u0661\u0662 \u0648 12',
      'a\n1',
      '1\u200C2',
      'a  b',
      'a   b    c',
      'a  \nb',
      '\u0633\u0644\u0627\u0645   \u062F\u0646\u06CC\u0627',
      '   abc',
      '\n    x',
      'a\t\tb',
      'a \u200C b',
      'a b',
      'a    ',
      'a   \nb',
      'a\n   \nb',
    ];

    for (final input in inputs) {
      test('input ${inputs.indexOf(input)}', () {
        final once = cleaner.clean(input);
        expect(cleaner.clean(once), once);
      });
    }
  });
}
