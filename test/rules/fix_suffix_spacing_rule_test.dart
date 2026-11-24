// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. Expected values come from Virastar (npm 0.22.1) with only the matching option enabled
// (see tool/virastar_reference.js), except where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const cases0 = <(String, String, String)>[
    (
      'plural \u0647\u0627',
      '\u06A9\u062A\u0627\u0628 \u0647\u0627',
      '\u06A9\u062A\u0627\u0628\u200C\u0647\u0627'
    ),
    (
      'plural \u0647\u0627 then a word',
      '\u06A9\u062A\u0627\u0628 \u0647\u0627 \u0631\u0627',
      '\u06A9\u062A\u0627\u0628\u200C\u0647\u0627 \u0631\u0627'
    ),
    (
      'plural \u0647\u0627\u06CC',
      '\u06A9\u062A\u0627\u0628 \u0647\u0627\u06CC \u0645\u0646',
      '\u06A9\u062A\u0627\u0628\u200C\u0647\u0627\u06CC \u0645\u0646'
    ),
    (
      'comparative \u062A\u0631',
      '\u06A9\u062A\u0627\u0628 \u062A\u0631',
      '\u06A9\u062A\u0627\u0628\u200C\u062A\u0631'
    ),
    (
      'comparative \u062A\u0631 then a word',
      '\u0628\u0632\u0631\u06AF \u062A\u0631 \u0627\u0632',
      '\u0628\u0632\u0631\u06AF\u200C\u062A\u0631 \u0627\u0632'
    ),
    (
      'superlative \u062A\u0631\u06CC\u0646',
      '\u0628\u0632\u0631\u06AF \u062A\u0631\u06CC\u0646',
      '\u0628\u0632\u0631\u06AF\u200C\u062A\u0631\u06CC\u0646'
    ),
    (
      'pronoun ending \u0627\u0645',
      '\u06A9\u062A\u0627\u0628 \u0627\u0645',
      '\u06A9\u062A\u0627\u0628\u200C\u0627\u0645'
    ),
    (
      'pronoun ending \u0627\u062A',
      '\u06A9\u062A\u0627\u0628 \u0627\u062A',
      '\u06A9\u062A\u0627\u0628\u200C\u0627\u062A'
    ),
    (
      'pronoun ending \u0627\u0634',
      '\u06A9\u062A\u0627\u0628 \u0627\u0634',
      '\u06A9\u062A\u0627\u0628\u200C\u0627\u0634'
    ),
    (
      'pronoun ending \u0627\u06CC\u062F',
      '\u06A9\u062A\u0627\u0628 \u0627\u06CC\u062F',
      '\u06A9\u062A\u0627\u0628\u200C\u0627\u06CC\u062F'
    ),
    (
      'possessive plural \u0647\u0627\u06CC\u06CC',
      '\u062E\u0627\u0646\u0647 \u0647\u0627\u06CC\u06CC',
      '\u062E\u0627\u0646\u0647\u200C\u0647\u0627\u06CC\u06CC'
    ),
    (
      'possessive plural \u0647\u0627\u06CC\u0645',
      '\u062E\u0627\u0646\u0647 \u0647\u0627\u06CC\u0645',
      '\u062E\u0627\u0646\u0647\u200C\u0647\u0627\u06CC\u0645'
    ),
    (
      'possessive plural \u0647\u0627\u06CC\u062A',
      '\u062E\u0627\u0646\u0647 \u0647\u0627\u06CC\u062A',
      '\u062E\u0627\u0646\u0647\u200C\u0647\u0627\u06CC\u062A'
    ),
    (
      'possessive plural \u0647\u0627\u06CC\u0634\u0627\u0646',
      '\u062E\u0627\u0646\u0647 \u0647\u0627\u06CC\u0634\u0627\u0646',
      '\u062E\u0627\u0646\u0647\u200C\u0647\u0627\u06CC\u0634\u0627\u0646'
    ),
    (
      'plural before a Persian comma',
      '\u06A9\u062A\u0627\u0628 \u0647\u0627\u060C',
      '\u06A9\u062A\u0627\u0628\u200C\u0647\u0627\u060C'
    ),
    (
      'plural before a dot',
      '\u06A9\u062A\u0627\u0628 \u0647\u0627.',
      '\u06A9\u062A\u0627\u0628\u200C\u0647\u0627.'
    ),
    (
      'a suffix followed by a letter is not a suffix',
      '\u06A9\u062A\u0627\u0628 \u0647\u0627\u0648',
      '\u06A9\u062A\u0627\u0628 \u0647\u0627\u0648'
    ),
    ('a Latin word before the suffix', 'abc \u0647\u0627', 'abc \u0647\u0627'),
    (
      'a ZWNJ already before the space',
      '\u06A9\u062A\u0627\u0628\u200C \u0647\u0627',
      '\u06A9\u062A\u0627\u0628\u200C \u0647\u0627'
    ),
    (
      'a diacritic before the space',
      '\u06A9\u062A\u0627\u0628\u064E \u0647\u0627',
      '\u06A9\u062A\u0627\u0628\u064E\u200C\u0647\u0627'
    ),
    (
      'pronoun ending as a separate word (known hazard)',
      '\u0645\u0646 \u0627\u0645',
      '\u0645\u0646\u200C\u0627\u0645'
    ),
    (
      '\u062A\u0631 as a separate word (known hazard)',
      '\u0622\u0628 \u062A\u0631 \u0634\u062F',
      '\u0622\u0628\u200C\u062A\u0631 \u0634\u062F'
    ),
    (
      'comparative \u062A\u0631\u06CC',
      '\u06A9\u062A\u0627\u0628 \u062A\u0631\u06CC',
      '\u06A9\u062A\u0627\u0628\u200C\u062A\u0631\u06CC'
    ),
    (
      'pronoun ending \u0645\u0627\u0646',
      '\u06A9\u062A\u0627\u0628 \u0645\u0627\u0646',
      '\u06A9\u062A\u0627\u0628\u200C\u0645\u0627\u0646'
    ),
    (
      'pronoun ending \u062A\u0627\u0646',
      '\u06A9\u062A\u0627\u0628 \u062A\u0627\u0646',
      '\u06A9\u062A\u0627\u0628\u200C\u062A\u0627\u0646'
    ),
    (
      'pronoun ending \u0634\u0627\u0646',
      '\u06A9\u062A\u0627\u0628 \u0634\u0627\u0646',
      '\u06A9\u062A\u0627\u0628\u200C\u0634\u0627\u0646'
    ),
    (
      'a one-letter word before the suffix',
      '\u062F\u0631 \u0647\u0627',
      '\u062F\u0631\u200C\u0647\u0627'
    ),
    (
      'two spaces are left alone',
      '\u06A9\u062A\u0627\u0628  \u0647\u0627',
      '\u06A9\u062A\u0627\u0628  \u0647\u0627'
    ),
    (
      'possessive plural \u0647\u0627\u06CC\u0645\u0627\u0646',
      '\u06A9\u062A\u0627\u0628 \u0647\u0627\u06CC\u0645\u0627\u0646',
      '\u06A9\u062A\u0627\u0628\u200C\u0647\u0627\u06CC\u0645\u0627\u0646'
    ),
    (
      'a suffix then a dot',
      '\u062E\u0627\u0646\u0647 \u0627\u0645.',
      '\u062E\u0627\u0646\u0647\u200C\u0627\u0645.'
    ),
    (
      'a suffix inside guillemets',
      '\u00AB\u06A9\u062A\u0627\u0628 \u0647\u0627\u00BB',
      '\u00AB\u06A9\u062A\u0627\u0628\u200C\u0647\u0627\u00BB'
    ),
    (
      'a suffix before a line break',
      '\u06A9\u062A\u0627\u0628 \u0647\u0627\n\u062E\u0648\u0628',
      '\u06A9\u062A\u0627\u0628\u200C\u0647\u0627\n\u062E\u0648\u0628'
    ),
    (
      'a line break before the suffix',
      '\u06A9\u062A\u0627\u0628\n\u0647\u0627',
      '\u06A9\u062A\u0627\u0628\n\u0647\u0627'
    ),
    (
      'pronoun ending \u0627\u0646\u062F',
      '\u06A9\u062A\u0627\u0628 \u0627\u0646\u062F',
      '\u06A9\u062A\u0627\u0628\u200C\u0627\u0646\u062F'
    ),
  ];

  group('FixSuffixSpacingRule', () {
    const rule = FixSuffixSpacingRule();
    for (final (name, input, expected) in cases0) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
