// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. Virastar runs this pass and FixBracesSpacingRule as one option; see the
// note in fix_braces_spacing_rule_test.dart.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = FixBracesSpacingInsideRule();

  const cases = <(String, String, String)>[
    ('round brackets', 'a( b )c', 'a(b)c'),
    ('spaces on one side only', '( a)', '(a)'),
    ('square brackets', '[ a ]', '[a]'),
    ('braces', '{ a }', '{a}'),
    ('curly quotes', '\u201C a \u201D', '\u201Ca\u201D'),
    ('guillemets', '\u00AB a \u00BB', '\u00ABa\u00BB'),
    ('several words', '(  a  b  )', '(a  b)'),
    ('line breaks inside', '(\n a \n)', '(a)'),
    ('an empty pair', '()', '()'),
    ('a pair with only a space', '( )', '( )'),
    ('text outside is kept', ' a ( b ) c ', ' a (b) c '),
    ('Markdown link in parentheses', '([x](y) )', '([x](y))'),
    ('two pairs', '( a )( b )', '(a)(b)'),
  ];

  group('FixBracesSpacingInsideRule', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
