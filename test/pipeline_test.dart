// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. Expected values come from Virastar (npm 0.22.1) run with the same options enabled.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  // The order follows Virastar's own order of operations.
  const cleaner = PersianCleaner([
    NormalizeLineEndingsRule(),
    FixArabicLettersRule(),
    FixDashesRule(),
    FixThreeDotsRule(),
    NormalizeEllipsisRule(),
    RemoveSpacesBeforeEllipsisRule(),
    FixEnglishQuotesPairsRule(),
    FixEnglishQuotesRule(),
    FixDigitsRule(),
    FixNumeralSymbolsRule(),
    FixPunctuationRule(),
    FixQuestionMarkRule(),
    NormalizeDatesRule(),
    FixBracesSpacingRule(),
    CleanupExtraMarksRule(),
    FixPunctuationSpacingRule(),
    KashidasAsParentheticRule(),
    CleanupKashidasRule(),
    FixBracesSpacingInsideRule(),
    FixMiscSpacingRule(),
    FixDiacriticsRule(),
    CollapseSpacesRule(),
    CollapseLineBreaksRule(),
    TrimTextRule(),
  ]);

  const cases = <(String, String, String)>[
    (
      'commas, question marks, digits and an ellipsis',
      '\u0633\u0644\u0627\u0645,  \u062F\u0646\u06CC\u0627; \u0686\u0637\u0648\u0631\u06CC?? \u0645\u0646 \u0661\u0662\u0663 \u0648 456 \u0647\u0633\u062A\u0645...',
      '\u0633\u0644\u0627\u0645\u060C \u062F\u0646\u06CC\u0627\u061B \u0686\u0637\u0648\u0631\u06CC\u061F \u0645\u0646 \u06F1\u06F2\u06F3 \u0648 \u06F4\u06F5\u06F6 \u0647\u0633\u062A\u0645\u2026'
    ),
    (
      'quotes and an en dash',
      '\u0627\u0648 \u06AF\u0641\u062A "\u0633\u0644\u0627\u0645" \u0648 \u0631\u0641\u062A--\u0628\u0639\u062F \u0628\u0631\u06AF\u0634\u062A',
      '\u0627\u0648 \u06AF\u0641\u062A \u00AB\u0633\u0644\u0627\u0645\u00BB \u0648 \u0631\u0641\u062A\u2013\u0628\u0639\u062F \u0628\u0631\u06AF\u0634\u062A'
    ),
    (
      'price, thousands separator and percent',
      '\u0642\u06CC\u0645\u062A: 1,000 \u062A\u0648\u0645\u0627\u0646 \u06CC\u0627 12.5 % \u062A\u062E\u0641\u06CC\u0641',
      '\u0642\u06CC\u0645\u062A: \u06F1\u066C\u06F0\u06F0\u06F0 \u062A\u0648\u0645\u0627\u0646 \u06CC\u0627 \u06F1\u06F2\u066B\u06F5 % \u062A\u062E\u0641\u06CC\u0641'
    ),
    (
      'letters, line endings, blank lines and exclamation marks',
      '\u0643\u062A\u0627\u0628  \u0647\u0627   \u064A  \u0645\u0646\r\n\r\n\r\n   \u062E\u0648\u0628  \u0627\u0633\u062A!!',
      '\u06A9\u062A\u0627\u0628 \u0647\u0627 \u06CC \u0645\u0646\n\n\u062E\u0648\u0628 \u0627\u0633\u062A!'
    ),
    (
      'mixed marks',
      '\u0686\u06CC!\u061F \u0646\u0647 \u061F!',
      '\u0686\u06CC\u061F! \u0646\u0647\u061F!'
    ),
    (
      'kashidas',
      '\u0645\u062A\u0646 \u0640 \u0628\u0627 \u0640 \u06A9\u0634\u06CC\u062F\u0647',
      '\u0645\u062A\u0646 \u2013 \u0628\u0627 \u2013 \u06A9\u0634\u06CC\u062F\u0647'
    ),
    (
      'English words are left alone',
      'a, b; c? ok',
      'a\u060C b\u061B c\u061F ok'
    ),
    (
      'Persian digits with symbols',
      '\u0646\u0631\u062E \u06F5,\u06F0\u06F0\u06F0 \u062A\u0648\u0645\u0627\u0646; 7.5%',
      '\u0646\u0631\u062E \u06F5\u066C\u06F0\u06F0\u06F0 \u062A\u0648\u0645\u0627\u0646\u061B \u06F7\u066B\u06F5\u066A'
    ),
    (
      'ranges with dashes',
      '\u0639\u062F\u062F 10--20 \u0648 \u0661\u0660---\u0662\u0660',
      '\u0639\u062F\u062F \u06F1\u06F0\u2013\u06F2\u06F0 \u0648 \u06F1\u06F0\u2014\u06F2\u06F0'
    ),
    (
      'brackets and punctuation',
      '\u0633\u0644\u0627\u0645 (  \u062F\u0646\u06CC\u0627 ) \u060C  \u062E\u0648\u0628 \u0627\u0633\u062A . \u00AB \u0628\u0644\u0647 \u00BB',
      '\u0633\u0644\u0627\u0645 (\u062F\u0646\u06CC\u0627)\u060C \u062E\u0648\u0628 \u0627\u0633\u062A. \u00AB\u0628\u0644\u0647\u00BB'
    ),
    (
      'a date',
      '\u062A\u0627\u0631\u06CC\u062E 05-01-2024 \u0627\u0633\u062A',
      '\u062A\u0627\u0631\u06CC\u062E \u06F2\u06F0\u06F2\u06F4/\u06F0\u06F1/\u06F0\u06F5 \u0627\u0633\u062A'
    ),
    (
      'time and decimal number',
      '\u0633\u0627\u0639\u062A 12 : 30 \u0648 \u0639\u062F\u062F 3. 5 \u0627\u0633\u062A',
      '\u0633\u0627\u0639\u062A \u06F1\u06F2:\u06F3\u06F0 \u0648 \u0639\u062F\u062F \u06F3.\u06F5 \u0627\u0633\u062A'
    ),
    (
      'honorific and bracketed number',
      '\u0645\u062D\u0645\u062F (\u0635) \u0648 \u0645\u0631\u062C\u0639 [12] \u0622\u0645\u062F',
      '\u0645\u062D\u0645\u062F(\u0635) \u0648 \u0645\u0631\u062C\u0639[\u06F1\u06F2] \u0622\u0645\u062F'
    ),
    (
      'differs from Virastar (trailing spaces): punctuation across lines',
      '\u0633\u0644\u0627\u0645 \u060C \u062F\u0646\u06CC\u0627\n\u062E\u0648\u0628\u06CC \u061F \n\n\n\u0628\u0644\u0647 !',
      '\u0633\u0644\u0627\u0645\u060C \u062F\u0646\u06CC\u0627\n\u062E\u0648\u0628\u06CC\u061F\n\n\u0628\u0644\u0647!'
    ),
  ];

  group('all rules together', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(cleaner.clean(input), expected));
    }
  });

  // A few inputs are not stable (see docs/rules_checklist.md, "Known
  // limitations"), so they are not in this list.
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
      '\u0633\u0644\u0627\u0645 , \u062F\u0646\u06CC\u0627',
      '\u0633\u0644\u0627\u0645\u060C\u062F\u0646\u06CC\u0627',
      '\u0633\u0644\u0627\u0645\u060C   \u062F\u0646\u06CC\u0627',
      'a.b',
      'e.g. x',
      '12:30',
      '12: 30',
      '12 : 30',
      '1.5',
      '\u06F1.\u06F5',
      'site.com',
      'a. com',
      '\u0633\u0627\u06CC\u062A. ir',
      '\u0686\u06CC \u061F!',
      '\u0686\u06CC\u061F!',
      '\u0686\u06CC ? !',
      '\u06CC\u06A9\u061B \u062F\u0648',
      'a:b',
      '\u0633\u0644\u0627\u0645.\n\u062F\u0646\u06CC\u0627',
      '\u0633\u0644\u0627\u0645. \n\u062F\u0646\u06CC\u0627',
      '\u0633\u0644\u0627\u0645.',
      '\u0633\u0644\u0627\u0645 .',
      '\u0633\u0644\u0627\u0645...',
      'a\u060Cb\u061Bc',
      '\u0646\u0647!',
      'x ; y',
      '(\u0633\u0644\u0627\u0645).',
      '\u0633\u0627\u0639\u062A 12:30:45',
      '\u0633\u0644\u0627\u0645 \u060C\u200C \u062F\u0646\u06CC\u0627',
      '\u0633\u0644\u0627\u0645.  \n\n\u062F\u0646\u06CC\u0627',
      'a. com/x',
      '\u062A\u0627 \u06F1\u06F2:\u06F3\u06F0 \u0628\u06CC\u0627',
      'ab.ir',
      '.',
      '..',
      ' . ',
      'a ,b',
      'x:\ny',
      '\u0633\u0644\u0627\u0645: \u062F\u0646\u06CC\u0627',
      'a(b)c',
      'a (b) c',
      'a(  b  )c',
      'a( b )',
      '(b)',
      'a [b] c',
      'a{ b }c',
      'a \u00ABb\u00BB c',
      'a\u00AB  b  \u00BBc',
      'a \u201Cb\u201D c',
      '(a)(b)',
      'a\n(b)\nc',
      'a (b)\nc',
      'a\u200C(b)\u200Cc',
      '\u0633\u0644\u0627\u0645(\u062F\u0646\u06CC\u0627)\u062E\u0648\u0628',
      '\u0633\u0644\u0627\u0645 ( \u062F\u0646\u06CC\u0627 ) \u062E\u0648\u0628',
      '( )',
      '()',
      'a (b\nc) d',
      '([x](y) )',
      'a  (  b  )  .',
      'a (b),',
      'a (b).',
      '\u00AB\u0633\u0644\u0627\u0645\u00BB\u060C',
      'f(x) = (y)',
      'a( b )c',
      '( a)',
      '[ a ]',
      '{ a }',
      '\u201C a \u201D',
      '\u00AB a \u00BB',
      '(  a  b  )',
      '(\n a \n)',
      ' a ( b ) c ',
      '( a )( b )',
      'a (\u0635) b',
      'a (\u0639\u062C)',
      'a (\u0633)',
      'a (\u0639)',
      'a (\u0631\u0647)',
      'a [12] b',
      'a [\u06F1\u06F2]',
      'a [x]',
      'a  (\u0635)',
      '(\u0635)',
      'a (ab)',
      '05-01-2024',
      '5/1/2024',
      '\u06F0\u06F5/\u06F0\u06F1/\u06F2\u06F0\u06F2\u06F4',
      '1-2-2024 \u0648 3-4-2025',
      '05-01/2024',
      '05-01-24',
      '123-01-2024',
      'a 05-01-2024 b',
      '1/2/3456',
      '1403/01/05',
      '\u0633\u0644\u0627\u0645,  \u062F\u0646\u06CC\u0627; \u0686\u0637\u0648\u0631\u06CC?? \u0645\u0646 \u0661\u0662\u0663 \u0648 456 \u0647\u0633\u062A\u0645...',
      '\u0627\u0648 \u06AF\u0641\u062A "\u0633\u0644\u0627\u0645" \u0648 \u0631\u0641\u062A--\u0628\u0639\u062F \u0628\u0631\u06AF\u0634\u062A',
      '\u0642\u06CC\u0645\u062A: 1,000 \u062A\u0648\u0645\u0627\u0646 \u06CC\u0627 12.5 % \u062A\u062E\u0641\u06CC\u0641',
      '\u0643\u062A\u0627\u0628  \u0647\u0627   \u064A  \u0645\u0646\r\n\r\n\r\n   \u062E\u0648\u0628  \u0627\u0633\u062A!!',
      '\u0686\u06CC!\u061F \u0646\u0647 \u061F!',
      '\u0645\u062A\u0646 \u0640 \u0628\u0627 \u0640 \u06A9\u0634\u06CC\u062F\u0647',
      'a, b; c? ok',
      '\u0646\u0631\u062E \u06F5,\u06F0\u06F0\u06F0 \u062A\u0648\u0645\u0627\u0646; 7.5%',
      '\u0639\u062F\u062F 10--20 \u0648 \u0661\u0660---\u0662\u0660',
      '\u0633\u0644\u0627\u0645 (  \u062F\u0646\u06CC\u0627 ) \u060C  \u062E\u0648\u0628 \u0627\u0633\u062A . \u00AB \u0628\u0644\u0647 \u00BB',
      '\u062A\u0627\u0631\u06CC\u062E 05-01-2024 \u0627\u0633\u062A',
      '\u0645\u062D\u0645\u062F (\u0635) \u0648 \u0645\u0631\u062C\u0639 [12] \u0622\u0645\u062F',
      '\u0633\u0644\u0627\u0645 \u060C \u062F\u0646\u06CC\u0627\n\u062E\u0648\u0628\u06CC \u061F \n\n\n\u0628\u0644\u0647 !',
      'a . b',
      '(a)  \u060C  (b)',
      'x (y) .',
      '\u0633\u0644\u0627\u0645 (\u062F\u0646\u06CC\u0627) ... \u062E\u0648\u0628',
    ];

    for (var i = 0; i < inputs.length; i++) {
      test('input $i', () {
        final once = cleaner.clean(inputs[i]);
        expect(cleaner.clean(once), once);
      });
    }
  });
}
