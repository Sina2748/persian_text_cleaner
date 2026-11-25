// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. Expected values come from Virastar (GitHub master, which has the code-block and
// inline-code options that the npm release 0.22.1 lacks) with only the matching
// option enabled, except where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = DecodeHtmlEntitiesRule();

  const cases = <(String, String, String)>[
    ('a quote entity', '&quot;a&quot;', '"a"'),
    ('decimal and hexadecimal numbers', '&#65;&#x42;', 'AB'),
    ('ampersand is not decoded', '&amp;', '&amp;'),
    ('no-break space is not decoded', '&nbsp;', '&nbsp;'),
    ('curly single quotes', '&lsquo;x&rsquo;', '\u2018x\u2019'),
    ('quote without a semicolon', '&quot', '"'),
    ('soft hyphen', '&shy;', '\u00AD'),
    ('an unknown name', '&foo;', '&foo;'),
    ('Persian letters as numbers', 'a &#1575;&#1576; b', 'a \u0627\u0628 b'),
    ('a hexadecimal number', '&#x627;', '\u0627'),
    ('zero-width non-joiner', '&zwnj;', '\u200C'),
    ('upper-case ZWNJ', '&ZWNJ;', '\u200C'),
    ('not sign', '&not;', '\u00AC'),
    ('apostrophe', '&apos;', '\''),
    ('number zero', '&#0;', '\u0000'),
    ('a curly quote without a semicolon is not decoded', '&lsquo', '&lsquo'),
    ('an ampersand in a name', 'AT&T', 'AT&T'),
    ('a doubled ampersand', '&&amp;', '&&amp;'),
    ('a number without a semicolon', '&#65', 'A'),
    ('a hexadecimal number without a semicolon', '&#x41', 'A'),
    ('a number just below the surrogates', 'x&#xD7FF;', 'x\uD7FF'),
    (
      'differs from Virastar: a number above U+FFFF is decoded correctly',
      '&#128512;',
      '\uD83D\uDE00'
    ),
    ('a number above U+10FFFF is kept', '&#99999999;', '&#99999999;'),
    (
      'a number too large to read is kept',
      '&#99999999999999999999999;',
      '&#99999999999999999999999;'
    ),
  ];

  group('DecodeHtmlEntitiesRule', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
