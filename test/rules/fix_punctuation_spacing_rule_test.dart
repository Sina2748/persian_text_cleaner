// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. Expected values come from Virastar (npm 0.22.1) with only the matching option enabled (see
// tool/virastar_reference.js), except where a test says it differs from Virastar. Differences are
// only in spaces at the edges of lines.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = FixPunctuationSpacingRule();

  const cases = <(String, String, String)>[
    (
      'space before a comma is removed',
      '\u0633\u0644\u0627\u0645 , \u062F\u0646\u06CC\u0627',
      '\u0633\u0644\u0627\u0645, \u062F\u0646\u06CC\u0627'
    ),
    (
      'a space is added after a Persian comma',
      '\u0633\u0644\u0627\u0645\u060C\u062F\u0646\u06CC\u0627',
      '\u0633\u0644\u0627\u0645\u060C \u062F\u0646\u06CC\u0627'
    ),
    (
      'several spaces after become one',
      '\u0633\u0644\u0627\u0645\u060C   \u062F\u0646\u06CC\u0627',
      '\u0633\u0644\u0627\u0645\u060C \u062F\u0646\u06CC\u0627'
    ),
    ('a dot between letters gets a space', 'a.b', 'a. b'),
    ('an abbreviation (known hazard)', 'e.g. x', 'e. g. x'),
    ('time without spaces', '12:30', '12:30'),
    ('space after the colon in a time is removed', '12: 30', '12:30'),
    ('spaces around the colon in a time', '12 : 30', '12:30'),
    ('decimal number', '1.5', '1.5'),
    ('space after the dot in a number is removed', '1. 5', '1.5'),
    ('Persian decimal number', '\u06F1.\u06F5', '\u06F1.\u06F5'),
    ('domain ending at the end of the text', 'site.com', 'site.com'),
    ('space before a domain ending', 'a. com', 'a.com'),
    (
      'Persian text then a domain ending',
      '\u0633\u0627\u06CC\u062A. ir',
      '\u0633\u0627\u06CC\u062A. ir'
    ),
    ('space before a mark pair', '\u0686\u06CC \u061F!', '\u0686\u06CC\u061F!'),
    ('mark pair without spaces', '\u0686\u06CC\u061F!', '\u0686\u06CC\u061F!'),
    ('spaced marks are joined', '\u0686\u06CC ? !', '\u0686\u06CC?!'),
    (
      'Persian semicolon',
      '\u06CC\u06A9\u061B \u062F\u0648',
      '\u06CC\u06A9\u061B \u062F\u0648'
    ),
    ('colon between letters', 'a:b', 'a: b'),
    (
      'mark before a line break',
      '\u0633\u0644\u0627\u0645.\n\u062F\u0646\u06CC\u0627',
      '\u0633\u0644\u0627\u0645.\n\u062F\u0646\u06CC\u0627'
    ),
    (
      'differs from Virastar (edge spaces): space after a mark before a line break',
      '\u0633\u0644\u0627\u0645. \n\u062F\u0646\u06CC\u0627',
      '\u0633\u0644\u0627\u0645.\n\u062F\u0646\u06CC\u0627'
    ),
    (
      'mark at the end',
      '\u0633\u0644\u0627\u0645.',
      '\u0633\u0644\u0627\u0645.'
    ),
    (
      'space before a final mark',
      '\u0633\u0644\u0627\u0645 .',
      '\u0633\u0644\u0627\u0645.'
    ),
    (
      'three dots (known hazard)',
      '\u0633\u0644\u0627\u0645...',
      '\u0633\u0644\u0627\u0645. . .'
    ),
    ('several different marks', 'a\u060Cb\u061Bc', 'a\u060C b\u061B c'),
    ('exclamation mark', '\u0646\u0647!', '\u0646\u0647!'),
    ('space before a semicolon', 'x ; y', 'x; y'),
    (
      'mark after a parenthesis',
      '(\u0633\u0644\u0627\u0645).',
      '(\u0633\u0644\u0627\u0645).'
    ),
    (
      'time with seconds',
      '\u0633\u0627\u0639\u062A 12:30:45',
      '\u0633\u0627\u0639\u062A 12:30: 45'
    ),
    (
      'ZWNJ before a comma',
      '\u0633\u0644\u0627\u0645 \u060C\u200C \u062F\u0646\u06CC\u0627',
      '\u0633\u0644\u0627\u0645\u060C \u062F\u0646\u06CC\u0627'
    ),
    (
      'differs from Virastar (edge spaces): two line breaks after a mark',
      '\u0633\u0644\u0627\u0645.  \n\n\u062F\u0646\u06CC\u0627',
      '\u0633\u0644\u0627\u0645.\n\n\u062F\u0646\u06CC\u0627'
    ),
    ('domain ending before a path', 'a. com/x', 'a.com/x'),
    (
      'Persian digits in a time',
      '\u062A\u0627 \u06F1\u06F2:\u06F3\u06F0 \u0628\u06CC\u0627',
      '\u062A\u0627 \u06F1\u06F2:\u06F3\u06F0 \u0628\u06CC\u0627'
    ),
    ('domain ending after letters', 'ab.ir', 'ab.ir'),
    ('only a dot', '.', '.'),
    ('only two dots', '..', '. .'),
    ('a dot with spaces around', ' . ', '.'),
    ('space before a comma without one after', 'a ,b', 'a, b'),
    ('colon before a line break', 'x:\ny', 'x:\ny'),
    (
      'colon with a space after',
      '\u0633\u0644\u0627\u0645: \u062F\u0646\u06CC\u0627',
      '\u0633\u0644\u0627\u0645: \u062F\u0646\u06CC\u0627'
    ),
  ];

  group('FixPunctuationSpacingRule', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
