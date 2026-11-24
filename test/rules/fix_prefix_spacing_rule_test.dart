// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. Expected values come from Virastar (npm 0.22.1) with only the matching option enabled
// (see tool/virastar_reference.js), except where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const cases0 = <(String, String, String)>[
    (
      '\u0645\u06CC and a verb',
      '\u0645\u06CC \u0631\u0648\u062F',
      '\u0645\u06CC\u200C\u0631\u0648\u062F'
    ),
    (
      '\u0646\u0645\u06CC and a verb',
      '\u0646\u0645\u06CC \u0631\u0648\u062F',
      '\u0646\u0645\u06CC\u200C\u0631\u0648\u062F'
    ),
    (
      '\u0628\u06CC and a noun',
      '\u0628\u06CC \u062E\u0627\u0646\u0645\u0627\u0646',
      '\u0628\u06CC\u200C\u062E\u0627\u0646\u0645\u0627\u0646'
    ),
    (
      'a word that only starts with \u0645\u06CC',
      '\u0645\u06CC\u0632',
      '\u0645\u06CC\u0632'
    ),
    (
      'after another word',
      '\u0627\u0648 \u0645\u06CC \u0631\u0648\u062F',
      '\u0627\u0648 \u0645\u06CC\u200C\u0631\u0648\u062F'
    ),
    (
      '\u0645\u06CC as the month (known hazard)',
      '\u0645\u0627\u0647 \u0645\u06CC \u06F2\u06F0\u06F2\u06F0',
      '\u0645\u0627\u0647 \u0645\u06CC\u200C\u06F2\u06F0\u06F2\u06F0'
    ),
    (
      'two spaces are left alone',
      '\u0645\u06CC  \u0631\u0648\u062F',
      '\u0645\u06CC  \u0631\u0648\u062F'
    ),
    (
      'a line break is left alone',
      '\u0645\u06CC\n\u0631\u0648\u062F',
      '\u0645\u06CC\n\u0631\u0648\u062F'
    ),
    (
      '\u0628\u06CC twice',
      '\u0628\u06CC \u0628\u06CC \u0633\u06CC',
      '\u0628\u06CC\u200C\u0628\u06CC \u0633\u06CC'
    ),
    (
      '\u0647\u0645\u06CC is not a prefix here',
      '\u0647\u0645\u06CC \u0631\u0648\u062F',
      '\u0647\u0645\u06CC \u0631\u0648\u062F'
    ),
    (
      '\u0645\u06CC at the end',
      '\u0627\u0648 \u0645\u06CC',
      '\u0627\u0648 \u0645\u06CC'
    ),
    ('only \u0645\u06CC', '\u0645\u06CC', '\u0645\u06CC'),
    (
      'two spaces after \u0646\u0645\u06CC',
      '\u0646\u0645\u06CC  \u0631\u0648\u062F',
      '\u0646\u0645\u06CC  \u0631\u0648\u062F'
    ),
    (
      'both prefixes in a sentence',
      '\u0645\u06CC \u0631\u0648\u062F \u0648 \u0628\u06CC \u062E\u0627\u0646\u0645\u0627\u0646 \u0627\u0633\u062A',
      '\u0645\u06CC\u200C\u0631\u0648\u062F \u0648 \u0628\u06CC\u200C\u062E\u0627\u0646\u0645\u0627\u0646 \u0627\u0633\u062A'
    ),
    (
      'ZWNJ before the prefix',
      '\u200C\u0645\u06CC \u0631\u0648\u062F',
      '\u200C\u0645\u06CC \u0631\u0648\u062F'
    ),
    (
      'a ZWNJ after the space',
      '\u0645\u06CC \u200C\u0631\u0648\u062F',
      '\u0645\u06CC\u200C\u200C\u0631\u0648\u062F'
    ),
    (
      'a no-break space is left alone',
      '\u0628\u06CC\u00A0\u062E\u0627\u0646\u0645\u0627\u0646',
      '\u0628\u06CC\u00A0\u062E\u0627\u0646\u0645\u0627\u0646'
    ),
  ];

  group('FixPrefixSpacingRule', () {
    const rule = FixPrefixSpacingRule();
    for (final (name, input, expected) in cases0) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
