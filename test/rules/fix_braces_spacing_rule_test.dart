// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. Virastar runs this pass and FixBracesSpacingInsideRule as one option; the
// expected values here are checked by running both passes and comparing with
// Virastar after trimming the spaces at the edges of each line.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = FixBracesSpacingRule();

  const cases = <(String, String, String)>[
    ('no spaces around', 'a(b)c', 'a (b) c'),
    ('one space around is kept', 'a (b) c', 'a (b) c'),
    ('spaces inside are removed', 'a(  b  )c', 'a (b) c'),
    ('trailing pair with inner spaces', 'a( b )', 'a (b)'),
    ('only a pair', '(b)', '(b)'),
    ('square brackets', 'a [b] c', 'a [b] c'),
    ('braces', 'a{ b }c', 'a {b} c'),
    ('guillemets', 'a \u00ABb\u00BB c', 'a \u00ABb\u00BB c'),
    (
      'guillemets with inner spaces',
      'a\u00AB  b  \u00BBc',
      'a \u00ABb\u00BB c'
    ),
    ('curly quotes', 'a \u201Cb\u201D c', 'a \u201Cb\u201D c'),
    ('two pairs in a row', '(a)(b)', '(a)  (b)'),
    ('pair on its own line', 'a\n(b)\nc', 'a\n(b)\nc'),
    ('pair before a line break', 'a (b)\nc', 'a (b)\nc'),
    ('ZWNJ around a pair', 'a\u200C(b)\u200Cc', 'a (b) c'),
    (
      'Persian words around a pair',
      '\u0633\u0644\u0627\u0645(\u062F\u0646\u06CC\u0627)\u062E\u0648\u0628',
      '\u0633\u0644\u0627\u0645 (\u062F\u0646\u06CC\u0627) \u062E\u0648\u0628'
    ),
    (
      'Persian words with inner spaces',
      '\u0633\u0644\u0627\u0645 ( \u062F\u0646\u06CC\u0627 ) \u062E\u0648\u0628',
      '\u0633\u0644\u0627\u0645 (\u062F\u0646\u06CC\u0627) \u062E\u0648\u0628'
    ),
    ('a pair with only a space inside', '( )', '( )'),
    ('an empty pair', '()', '()'),
    ('a pair across lines', 'a (b\nc) d', 'a (b\nc) d'),
    ('a Markdown link inside parentheses', '([x](y) )', '( [x] (y) )'),
    ('extra spaces around', 'a  (  b  )  .', 'a (b) .'),
    ('comma after a pair', 'a (b),', 'a (b) ,'),
    ('dot after a pair', 'a (b).', 'a (b) .'),
    (
      'guillemets then a Persian comma',
      '\u00AB\u0633\u0644\u0627\u0645\u00BB\u060C',
      '\u00AB\u0633\u0644\u0627\u0645\u00BB \u060C'
    ),
    ('a formula', 'f(x) = (y)', 'f (x) = (y)'),
  ];

  group('FixBracesSpacingRule', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
