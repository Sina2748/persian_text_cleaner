// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. Expected values come from Virastar (GitHub master, which has the code-block and
// inline-code options that the npm release 0.22.1 lacks) with only the matching
// option enabled, except where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  // The rules would change the text inside every region if it were not
  // protected: digits, commas, question marks and spacing around punctuation.
  const rules = <CleaningRule>[
    FixDigitsRule(),
    FixPunctuationRule(),
    FixQuestionMarkRule(),
    FixPunctuationSpacingRule(),
  ];

  const cases = <(String, PreservedRegion, String, String)>[
    (
      'uris: a URL with a query and a comma',
      PreservedRegion.uris,
      '\u0628\u0647 https://example.com/a?b=1,2 \u0645\u0631\u0627\u062C\u0639\u0647 \u06A9\u0646',
      '\u0628\u0647 https://example.com/a?b=1,2 \u0645\u0631\u0627\u062C\u0639\u0647 \u06A9\u0646'
    ),
    (
      'uris: a URL followed by Persian text',
      PreservedRegion.uris,
      '\u0644\u06CC\u0646\u06A9: http://a.b/c \u0648 \u0628\u0639\u062F',
      '\u0644\u06CC\u0646\u06A9: http://a.b/c \u0648 \u0628\u0639\u062F'
    ),
    (
      'uris: a URL with a decimal number in its path',
      PreservedRegion.uris,
      'see http://x.y/1.5 now, ok',
      'see http://x.y/1.5 now, ok'
    ),
    (
      'uris: a Markdown link target',
      PreservedRegion.uris,
      '[\u0633\u0627\u06CC\u062A](https://example.com/page?x=1) \u062E\u0648\u0628',
      '[\u0633\u0627\u06CC\u062A](https://example.com/page?x=1) \u062E\u0648\u0628'
    ),
    (
      'differs from Virastar (it trims the link): a Markdown link target with spaces inside the parentheses',
      PreservedRegion.uris,
      '[a]( http://x.y/ ) b',
      '[a]( http://x.y/ ) b'
    ),
    (
      'uris: a mailto address',
      PreservedRegion.uris,
      '\u0627\u06CC\u0645\u06CC\u0644 mailto:me@example.com \u0628\u0632\u0646',
      '\u0627\u06CC\u0645\u06CC\u0644 mailto:me@example.com \u0628\u0632\u0646'
    ),
    (
      'uris: a number with a comma next to a URL with one',
      PreservedRegion.uris,
      '\u0645\u0628\u0644\u063A 1,000 \u0648 http://a.b/1,000 \u062A\u0645\u0627\u0645',
      '\u0645\u0628\u0644\u063A \u06F1\u060C \u06F0\u06F0\u06F0 \u0648 http://a.b/1,000 \u062A\u0645\u0627\u0645'
    ),
    (
      'uris: an FTP URL',
      PreservedRegion.uris,
      'ftp://host/file.txt',
      'ftp://host/file.txt'
    ),
    (
      'uris: anything shaped like a scheme is protected (known hazard)',
      PreservedRegion.uris,
      'note:foo bar',
      'note:foo bar'
    ),
    (
      'inlineCode: code with a comma',
      PreservedRegion.inlineCode,
      '\u0627\u0632 `a.b(1,2)` \u0627\u0633\u062A\u0641\u0627\u062F\u0647 \u06A9\u0646',
      '\u0627\u0632 `a.b(1,2)` \u0627\u0633\u062A\u0641\u0627\u062F\u0647 \u06A9\u0646'
    ),
    (
      'inlineCode: code with a question mark and numbers',
      PreservedRegion.inlineCode,
      '\u06A9\u062F `x?y:z` \u0648 `1,000` \u062A\u0645\u0627\u0645',
      '\u06A9\u062F `x?y:z` \u0648 `1,000` \u062A\u0645\u0627\u0645'
    ),
    (
      'inlineCode: two code spans',
      PreservedRegion.inlineCode,
      '`a` , `b`',
      '`a`\u060C `b`'
    ),
    (
      'inlineCode: no code',
      PreservedRegion.inlineCode,
      '\u0628\u062F\u0648\u0646 \u06A9\u062F 1,000',
      '\u0628\u062F\u0648\u0646 \u06A9\u062F \u06F1\u060C \u06F0\u06F0\u06F0'
    ),
    (
      'inlineCode: an unclosed backtick',
      PreservedRegion.inlineCode,
      '`\u06CC\u06A9',
      '`\u06CC\u06A9'
    ),
    (
      'codeBlocks: a fenced block in a text',
      PreservedRegion.codeBlocks,
      '\u0645\u062A\u0646\n```js\nconst a = [1,2];\nx ? y : z\n```\n\u067E\u0627\u06CC\u0627\u0646',
      '\u0645\u062A\u0646\n```js\nconst a = [1,2];\nx ? y : z\n```\n\u067E\u0627\u06CC\u0627\u0646'
    ),
    (
      'codeBlocks: only a fenced block',
      PreservedRegion.codeBlocks,
      '```\n\u0631\u0627\u0633\u062A,\u0686\u067E\n```',
      '```\n\u0631\u0627\u0633\u062A,\u0686\u067E\n```'
    ),
    (
      'codeBlocks: a fenced block on one line',
      PreservedRegion.codeBlocks,
      'a ```x,1``` b',
      'a ```x,1``` b'
    ),
    (
      'codeBlocks: no code block',
      PreservedRegion.codeBlocks,
      '\u0645\u062A\u0646 \u0628\u062F\u0648\u0646 \u06A9\u062F , \u06CC\u06A9',
      '\u0645\u062A\u0646 \u0628\u062F\u0648\u0646 \u06A9\u062F\u060C \u06CC\u06A9'
    ),
    (
      'html: a tag around text',
      PreservedRegion.html,
      '<b>\u0633\u0644\u0627\u0645,\u062F\u0646\u06CC\u0627</b> \u062E\u0648\u0628',
      '<b>\u0633\u0644\u0627\u0645\u060C \u062F\u0646\u06CC\u0627</b> \u062E\u0648\u0628'
    ),
    (
      'html: an attribute with a comma',
      PreservedRegion.html,
      '<a href="x?y=1,2">\u0644\u06CC\u0646\u06A9</a> \u0628\u0639\u062F',
      '<a href="x?y=1,2">\u0644\u06CC\u0646\u06A9</a> \u0628\u0639\u062F'
    ),
    (
      'html: a self-closing tag',
      PreservedRegion.html,
      'a<br/>b , c',
      'a<br/>b\u060C c'
    ),
    (
      'html: a space after the bracket is not a tag',
      PreservedRegion.html,
      '< b>x</b>',
      '< b>x</b>'
    ),
    (
      'html: upper-case tag and attribute',
      PreservedRegion.html,
      '<DIV class="a,b">\u0633\u0644\u0627\u0645</DIV>',
      '<DIV class="a,b">\u0633\u0644\u0627\u0645</DIV>'
    ),
    (
      'htmlComments: a comment',
      PreservedRegion.htmlComments,
      '\u0645\u062A\u0646 <!-- note, 1,2 ? --> \u0628\u0639\u062F , ok',
      '\u0645\u062A\u0646 <!-- note, 1,2 ? --> \u0628\u0639\u062F\u060C ok'
    ),
    (
      'htmlComments: only a comment',
      PreservedRegion.htmlComments,
      '<!-- a -->',
      '<!-- a -->'
    ),
    (
      'htmlComments: a comment across lines',
      PreservedRegion.htmlComments,
      'x <!-- \u06CC\u06A9\n\u062F\u0648 , \u0633\u0647 --> y',
      'x <!-- \u06CC\u06A9\n\u062F\u0648 , \u0633\u0647 --> y'
    ),
    (
      'frontMatter: front matter then text',
      PreservedRegion.frontMatter,
      '---\ntitle: a,b\n---\n\u0645\u062A\u0646 , ok',
      '---\ntitle: a,b\n---\n\u0645\u062A\u0646\u060C ok'
    ),
    (
      'frontMatter: dashes that are not at the start',
      PreservedRegion.frontMatter,
      '\u0645\u062A\u0646\n---\ntitle: a,b\n---\n\u0628\u0639\u062F',
      '\u0645\u062A\u0646\n---\ntitle: a\u060C b\n---\n\u0628\u0639\u062F'
    ),
    (
      'frontMatter: front matter without an end',
      PreservedRegion.frontMatter,
      '---\nx: 1,2\n',
      '---\nx: \u06F1\u060C \u06F2\n'
    ),
    (
      'brackets: text in square brackets',
      PreservedRegion.brackets,
      '\u0645\u062A\u0646 [a,1,2] \u0628\u0639\u062F , ok',
      '\u0645\u062A\u0646 [a,1,2] \u0628\u0639\u062F\u060C ok'
    ),
    (
      'brackets: two bracket pairs',
      PreservedRegion.brackets,
      '[1,2][3,4]',
      '[1,2][3,4]'
    ),
    ('brackets: an unclosed bracket', PreservedRegion.brackets, 'x [y', 'x [y'),
    (
      'braces: text in curly braces',
      PreservedRegion.braces,
      '\u0645\u062A\u0646 {a,1,2} \u0628\u0639\u062F , ok',
      '\u0645\u062A\u0646 {a,1,2} \u0628\u0639\u062F\u060C ok'
    ),
    (
      'braces: double braces and single braces',
      PreservedRegion.braces,
      '{{x,1}} \u0648 {y}',
      '{{x,1}} \u0648 {y}'
    ),
    (
      'nbsps: a no-break space entity',
      PreservedRegion.nbsps,
      'a&nbsp;b , c',
      'a&nbsp;b\u060C c'
    ),
    (
      'nbsps: a numeric no-break space entity',
      PreservedRegion.nbsps,
      'a&#160;b',
      'a&#160;b'
    ),
    (
      'nbsps: an upper-case entity',
      PreservedRegion.nbsps,
      'x &NBSP; y',
      'x &NBSP; y'
    ),
    (
      'nbsps: an entity before a comma',
      PreservedRegion.nbsps,
      'a&nbsp;,b',
      'a&nbsp;\u060C b'
    ),
    (
      'entities: an ampersand entity',
      PreservedRegion.entities,
      'a &amp; b , c',
      'a &amp; b\u060C c'
    ),
    (
      'entities: a named entity without spaces',
      PreservedRegion.entities,
      'a&copy;b',
      'a&copy;b'
    ),
    (
      'entities: a numeric entity',
      PreservedRegion.entities,
      'x&#8212;y',
      'x&#8212;y'
    ),
    (
      'entities: an ampersand in a name',
      PreservedRegion.entities,
      'AT&T , ok',
      'AT&T\u060C ok'
    ),
    (
      'entities: an unknown and a known entity',
      PreservedRegion.entities,
      '&foo; \u0648 &lt;b&gt;',
      '&foo; \u0648 &lt;b&gt;'
    ),
  ];

  group('PreservedRegion', () {
    for (final (name, region, input, expected) in cases) {
      test(name, () {
        final cleaner = PersianCleaner(rules, preserve: [region]);
        expect(cleaner.clean(input), expected);
      });
    }
  });

  group('decodeHtmlEntities', () {
    const withRegions = <(String, String, String)>[
      (
        'entities are decoded and the others kept',
        'a&nbsp;b &quot;x&quot; &foo; &amp;',
        'a&nbsp;b "x" &foo; &amp;'
      ),
      (
        'curly quotes and numeric entities',
        '&lsquo;x&rsquo; &#65; &#x42;',
        '\u2018x\u2019 A B'
      ),
      ('two no-break space entities', '&nbsp;&#160;', '&nbsp;&#160;'),
      ('a name with an ampersand and a joiner', 'AT&T &zwnj;', 'AT&T \u200C'),
    ];
    for (final (name, input, expected) in withRegions) {
      test(name, () {
        const cleaner = PersianCleaner(
          [],
          preserve: [PreservedRegion.nbsps, PreservedRegion.entities],
          decodeHtmlEntities: true,
        );
        expect(cleaner.clean(input), expected);
      });
    }

    const alone = <(String, String, String)>[
      (
        'decoding without preserved regions 1',
        '&quot;a&quot; &amp; &#65;',
        '"a" &amp; A'
      ),
      (
        'decoding without preserved regions 2',
        '&nbsp; &lsquo;',
        '&nbsp; \u2018'
      ),
    ];
    for (final (name, input, expected) in alone) {
      test(name, () {
        const cleaner = PersianCleaner([], decodeHtmlEntities: true);
        expect(cleaner.clean(input), expected);
      });
    }
  });

  group('placeholders', () {
    test('a region inside another region is restored', () {
      const cleaner = PersianCleaner(
        [FixPunctuationRule(), FixPunctuationSpacingRule()],
        preserve: [PreservedRegion.inlineCode, PreservedRegion.brackets],
      );
      expect(cleaner.clean('[a `b,c`, d] , e'), '[a `b,c`, d]\u060C e');
    });

    test('private-use characters in the text do not confuse it', () {
      const cleaner = PersianCleaner(
        [FixPunctuationRule(), FixPunctuationSpacingRule()],
        preserve: [PreservedRegion.inlineCode],
      );
      expect(cleaner.clean('a\uE000\uE001\uE100 `x,1` b,c'),
          'a\uE000\uE001\uE100 `x,1` b\u060C c');
    });

    test('more than ten regions are restored in order', () {
      const cleaner = PersianCleaner(
        [FixDigitsRule()],
        preserve: [PreservedRegion.inlineCode],
      );
      const input =
          '`c0` `c1` `c2` `c3` `c4` `c5` `c6` `c7` `c8` `c9` `c10` `c11`';
      expect(cleaner.clean(input), input);
    });

    test('the order of the preserve list does not matter', () {
      const rules = [FixPunctuationRule()];
      const text = '[a, `b,c`]';
      const one = PersianCleaner(
        rules,
        preserve: [PreservedRegion.inlineCode, PreservedRegion.brackets],
      );
      const two = PersianCleaner(
        rules,
        preserve: [PreservedRegion.brackets, PreservedRegion.inlineCode],
      );
      expect(one.clean(text), two.clean(text));
    });

    test('no regions and no decoding is the same as just the rules', () {
      const rules = [FixPunctuationRule()];
      const cleaner = PersianCleaner(rules);
      expect(cleaner.clean('a,b'), rules.single.apply('a,b'));
    });
  });
}
