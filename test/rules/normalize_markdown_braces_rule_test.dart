// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. Expected values come from Virastar (GitHub master, which has the code-block and
// inline-code options that the npm release 0.22.1 lacks) with only the matching
// option enabled, except where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = NormalizeMarkdownBracesRule();

  const cases = <(String, String, String)>[
    ('an image with a space after the bang', '! [alt] (src)', '![alt](src)'),
    (
      'differs from Virastar (it removes the space after an image): an image followed by text',
      '! [alt](src) text',
      '![alt](src) text'
    ),
    (
      'a bracket pair and a parenthesis pair',
      '![alt] (src) text',
      '![alt](src) text'
    ),
    ('a link with a space', '[text] (link)', '[text](link)'),
    ('a link with two spaces', '[text]  (link)', '[text](link)'),
    ('a link with a tab', '[text]\t(link)', '[text](link)'),
    ('double brackets', '[[ text ]]', '[[text]]'),
    ('double parentheses', '(( text ))', '((text))'),
    ('double braces', '{{ text }}', '{{text}}'),
    ('triple braces', '{{{ text }}}', '{{{text}}}'),
    ('a space before the last bracket', '[[text] ]', '[[text]]'),
    ('a space before the last parenthesis', '((text) )', '((text))'),
    ('a space before the last brace', '{{text} }', '{{text}}'),
    ('two links in a text', 'a [b] (c) d [e] (f)', 'a [b](c) d [e](f)'),
    (
      'a line break between bracket and parenthesis is kept',
      '[a] \n(b)',
      '[a] \n(b)'
    ),
    (
      'differs from Virastar (it removes the space after an image): two images',
      'x ! [a] (b) y ! [c] (d)',
      'x ![a](b) y ![c](d)'
    ),
    ('spaces inside the link text', '[ a ] (b)', '[ a ](b)'),
    ('an image with two spaces', '! [a]  (b)', '! [a](b)'),
  ];

  group('NormalizeMarkdownBracesRule', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
