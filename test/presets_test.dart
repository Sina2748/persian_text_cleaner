// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. The expectations for PersianCleaner.standard are the ones checked against Virastar
// (GitHub master, default options) in full_cleaner_test.dart; the search ones are
// written from the description of FoldForSearchRule.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  group('PersianCleaner.standard', () {
    const cases = <(String, String, String)>[
      (
        'a URL in a sentence',
        '\u0628\u0631\u0627\u06CC \u0627\u0637\u0644\u0627\u0639\u0627\u062A \u0628\u06CC\u0634\u062A\u0631 \u0628\u0647 https://example.com/a?b=1,2 \u0645\u0631\u0627\u062C\u0639\u0647 \u06A9\u0646\u06CC\u062F.',
        '\u0628\u0631\u0627\u06CC \u0627\u0637\u0644\u0627\u0639\u0627\u062A \u0628\u06CC\u0634\u062A\u0631 \u0628\u0647 https://example.com/a?b=1,2 \u0645\u0631\u0627\u062C\u0639\u0647 \u06A9\u0646\u06CC\u062F.'
      ),
      (
        'inline code',
        '\u0627\u0632 \u062F\u0633\u062A\u0648\u0631 `npm install` \u0627\u0633\u062A\u0641\u0627\u062F\u0647 \u06A9\u0646\u06CC\u062F , \u0633\u067E\u0633 `npm start` \u0631\u0627 \u0628\u0632\u0646\u06CC\u062F.',
        '\u0627\u0632 \u062F\u0633\u062A\u0648\u0631 `npm install` \u0627\u0633\u062A\u0641\u0627\u062F\u0647 \u06A9\u0646\u06CC\u062F\u060C \u0633\u067E\u0633 `npm start` \u0631\u0627 \u0628\u0632\u0646\u06CC\u062F.'
      ),
      (
        'differs from Virastar (trailing spaces): a code block',
        '\u06A9\u062F:\n```js\nconst a = [1,2];\nif (a ? b : c) {}\n```\n\u067E\u0627\u06CC\u0627\u0646',
        '\u06A9\u062F:\n```js\nconst a = [1,2];\nif (a ? b : c) {}\n```\n\u067E\u0627\u06CC\u0627\u0646'
      ),
      (
        'HTML tags',
        '\u0645\u062A\u0646 <b>\u0645\u0647\u0645,\u0627\u0633\u062A</b> \u0648 <a href="https://x.y/1,2">\u0644\u06CC\u0646\u06A9</a> .',
        '\u0645\u062A\u0646 <b>\u0645\u0647\u0645\u060C \u0627\u0633\u062A</b> \u0648 <a href="https://x.y/1,2">\u0644\u06CC\u0646\u06A9</a>.'
      ),
      (
        'an HTML comment',
        '\u06CC\u0627\u062F\u062F\u0627\u0634\u062A <!-- \u0627\u06CC\u0646 , \u06CC\u06A9 \u061F \u0646\u0638\u0631 \u0627\u0633\u062A --> \u0628\u0639\u062F',
        '\u06CC\u0627\u062F\u062F\u0627\u0634\u062A <!-- \u0627\u06CC\u0646 , \u06CC\u06A9 \u061F \u0646\u0638\u0631 \u0627\u0633\u062A --> \u0628\u0639\u062F'
      ),
      (
        'front matter',
        '---\ntitle: "\u0633\u0644\u0627\u0645, \u062F\u0646\u06CC\u0627"\ndate: 2024-01-05\n---\n\u0645\u062A\u0646 \u0627\u0635\u0644\u06CC , \u0627\u06CC\u0646\u062C\u0627',
        '---\ntitle: "\u0633\u0644\u0627\u0645, \u062F\u0646\u06CC\u0627"\ndate: 2024-01-05\n---\n\u0645\u062A\u0646 \u0627\u0635\u0644\u06CC\u060C \u0627\u06CC\u0646\u062C\u0627'
      ),
      (
        'entities',
        '\u0642\u06CC\u0645\u062A 1,000&nbsp;\u062A\u0648\u0645\u0627\u0646 \u0648 &quot;\u0646\u0642\u0644 \u0642\u0648\u0644&quot; \u0648 &amp; \u0639\u0644\u0627\u0645\u062A',
        '\u0642\u06CC\u0645\u062A \u06F1\u066C\u06F0\u06F0\u06F0&nbsp;\u062A\u0648\u0645\u0627\u0646 \u0648 \u00AB\u0646\u0642\u0644 \u0642\u0648\u0644\u00BB \u0648 &amp; \u0639\u0644\u0627\u0645\u062A'
      ),
      (
        'a Markdown link',
        '[\u0633\u0627\u06CC\u062A \u0645\u0627](https://example.com/page?x=1) \u0631\u0627 \u0628\u0628\u06CC\u0646\u06CC\u062F \u060C  \u062E\u0648\u0628 \u0627\u0633\u062A .',
        '[\u0633\u0627\u06CC\u062A \u0645\u0627](https://example.com/page?x=1) \u0631\u0627 \u0628\u0628\u06CC\u0646\u06CC\u062F\u060C \u062E\u0648\u0628 \u0627\u0633\u062A.'
      ),
      (
        'differs from Virastar (it removes the space after an image): an image and a link',
        '! [\u062A\u0635\u0648\u06CC\u0631] (img.png) \u0648 [\u0644\u06CC\u0646\u06A9] (http://a.b/c) \u062A\u0645\u0627\u0645',
        '![\u062A\u0635\u0648\u06CC\u0631](img. png) \u0648 [\u0644\u06CC\u0646\u06A9] (http://a.b/c) \u062A\u0645\u0627\u0645'
      ),
      (
        'lists',
        '\u00B7 \u06CC\u06A9\n\u00B7 \u062F\u0648\n\n\u0645\u062A\u0646\n\n* \u0627\u0644\u0641\n\n* \u0628',
        '- \u06CC\u06A9\n- \u062F\u0648\n\n\u0645\u062A\u0646\n\n* \u0627\u0644\u0641\n* \u0628'
      ),
      (
        'an ordered list',
        '1. \u0627\u0648\u0644\n2. \u062F\u0648\u0645\n3. \u0633\u0648\u0645',
        '\u06F1. \u0627\u0648\u0644\n\u06F2. \u062F\u0648\u0645\n\u06F3. \u0633\u0648\u0645'
      ),
      (
        'prefixes, suffixes and hamzeh',
        '\u0627\u0648 \u0645\u06CC \u0631\u0648\u062F \u0648 \u06A9\u062A\u0627\u0628 \u0647\u0627 \u0631\u0627 \u0645\u06CC \u062E\u0648\u0627\u0646\u062F , \u0648 \u062E\u0627\u0646\u0647 \u06CC \u0645\u0646 \u0628\u0632\u0631\u06AF \u062A\u0631 \u0627\u0633\u062A.',
        '\u0627\u0648 \u0645\u06CC\u200C\u0631\u0648\u062F \u0648 \u06A9\u062A\u0627\u0628\u200C\u0647\u0627 \u0631\u0627 \u0645\u06CC\u200C\u062E\u0648\u0627\u0646\u062F\u060C \u0648 \u062E\u0627\u0646\u0647\u0654 \u0645\u0646 \u0628\u0632\u0631\u06AF\u200C\u062A\u0631 \u0627\u0633\u062A.'
      ),
      (
        'an email address and a phone number',
        '\u0627\u06CC\u0645\u06CC\u0644: me@example.com , \u062A\u0644\u0641\u0646: 0912-123-4567',
        '\u0627\u06CC\u0645\u06CC\u0644: me@example. com\u060C \u062A\u0644\u0641\u0646: \u06F0\u06F9\u06F1\u06F2-\u06F1\u06F2\u06F3-\u06F4\u06F5\u06F6\u06F7'
      ),
      (
        'numeric entities',
        '&#1575;&#1576; \u0648 &#x62A;',
        '\u0627\u0628 \u0648 \u062A'
      ),
      (
        'time, date, code and URL',
        '\u0633\u0627\u0639\u062A 12:30 \u0648 \u062A\u0627\u0631\u06CC\u062E 05-01-2024 \u0648 `code,1.5` \u0648 http://a.b/c.d, \u062A\u0645\u0627\u0645',
        '\u0633\u0627\u0639\u062A \u06F1\u06F2:\u06F3\u06F0 \u0648 \u062A\u0627\u0631\u06CC\u062E \u06F2\u06F0\u06F2\u06F4/\u06F0\u06F1/\u06F0\u06F5 \u0648 `code,1.5` \u0648 http://a.b/c.d, \u062A\u0645\u0627\u0645'
      ),
      (
        'plain text with extra spaces',
        '\u0645\u062A\u0646 \u0633\u0627\u062F\u0647 \u0628\u062F\u0648\u0646 \u0647\u06CC\u0686 \u0646\u0627\u062D\u06CC\u0647 \u0645\u062D\u0627\u0641\u0638\u062A \u0634\u062F\u0647 \u060C  \u0641\u0642\u0637  \u0641\u0627\u0635\u0644\u0647 \u0647\u0627',
        '\u0645\u062A\u0646 \u0633\u0627\u062F\u0647 \u0628\u062F\u0648\u0646 \u0647\u06CC\u0686 \u0646\u0627\u062D\u06CC\u0647 \u0645\u062D\u0627\u0641\u0638\u062A \u0634\u062F\u0647\u060C \u0641\u0642\u0637 \u0641\u0627\u0635\u0644\u0647\u200C\u0647\u0627'
      ),
      (
        'shaped letters from a PDF',
        '\uFEB3\uFEE0\uFE8E\uFEE1 \uFEA9\uFEE7\uFBFF\uFE8E \u0648 \uFB90\uFE98\uFE8E\uFE8F \uFEA7\uFE8E\uFEE7\uFEEA\u060C  \uFB58\uFE8E\uFEAD\uFEB3\uFBFD ...',
        '\u0633\u0644\u0627\u0645 \u062F\u0646\u06CC\u0627 \u0648 \u06A9\u062A\u0627\u0628 \u062E\u0627\u0646\u0647\u060C \u067E\u0627\u0631\u0633\u06CC\u2026'
      ),
      (
        'a shaped word that starts with heh (visual ZWNJ)',
        '\uFEEB\uFED4\uFE98\uFEEA \u0648 \uFBFE\uFB8F',
        '\u0647\u0641\u062A\u0647 \u0648 \u06CC\u06A9'
      ),
      (
        'a version number and a URL',
        '\u0646\u0633\u062E\u0647 2.0 \u0627\u0632 https://example.com/v2.0/docs.html \u0645\u0646\u062A\u0634\u0631 \u0634\u062F.',
        '\u0646\u0633\u062E\u0647 \u06F2\u066B\u06F0 \u0627\u0632 https://example.com/v2.0/docs.html \u0645\u0646\u062A\u0634\u0631 \u0634\u062F.'
      ),
      (
        'HTML paragraphs',
        '<p>\u0645\u062A\u0646  \u0628\u0627   \u0641\u0627\u0635\u0644\u0647</p>\n\n\n<p>\u0628\u0639\u062F</p>',
        '<p>\u0645\u062A\u0646 \u0628\u0627 \u0641\u0627\u0635\u0644\u0647</p>\n\n<p>\u0628\u0639\u062F</p>'
      ),
      ('two code spans', 'a `b` c `d` e', 'a `b` c `d` e'),
    ];
    for (final (name, input, expected) in cases) {
      test(name, () => expect(PersianCleaner.standard.clean(input), expected));
    }
  });

  group('PersianCleaner.search', () {
    const cases = <(String, String, String)>[
      (
        'Arabic kaf and yeh become Persian',
        '\u0643\u062A\u0627\u0628 \u0639\u0644\u064A',
        '\u06A9\u062A\u0627\u0628 \u0639\u0644\u06CC'
      ),
      (
        'shaped letters become ordinary letters',
        '\uFEB3\uFEE0\uFE8E\uFEE1',
        '\u0633\u0644\u0627\u0645'
      ),
      (
        'a shaped word that starts with alef',
        '\uFE8D\uFBFE\uFEAE\uFE8D\uFEE5',
        '\u0627\u06CC\u0631\u0627\u0646'
      ),
      (
        'a visual ZWNJ from a shaped heh is removed',
        '\uFEEB\uFED4\uFE98\uFEEA',
        '\u0647\u0641\u062A\u0647'
      ),
      (
        'several variants at once',
        '\u0643\u064F\u062A\u0640\u0627\u0628\u200C\u0647\u0627 \u0661\u0662\u0663',
        '\u06A9\u062A\u0627\u0628\u0647\u0627 123'
      ),
      (
        'yeh with diacritics',
        '\u0639\u064E\u0644\u0650\u064A\u0651',
        '\u0639\u0644\u06CC'
      ),
      ('a shaped lam-alef', '\uFEFB', '\u0644\u0627'),
      (
        'a sentence with a ZWNJ',
        '\u0645\u06CC\u200C\u0631\u0648\u0645',
        '\u0645\u06CC\u0631\u0648\u0645'
      ),
      (
        'mixed Persian and English',
        'iPhone \u06F1\u06F5 \u0648 \u06AF\u0648\u0634\u06CC',
        'iPhone 15 \u0648 \u06AF\u0648\u0634\u06CC'
      ),
    ];
    for (final (name, input, expected) in cases) {
      test(name, () => expect(PersianCleaner.search.clean(input), expected));
    }
  });

  group('persianSearchKey', () {
    const cases = <(String, String, String, bool)>[
      (
        'letters in lower case, spaces collapsed and trimmed',
        '  Hello   World  ',
        'hello world',
        false
      ),
      (
        'two spaces between Persian words',
        '\u06A9\u062A\u0627\u0628  \u0647\u0627',
        '\u06A9\u062A\u0627\u0628 \u0647\u0627',
        false
      ),
      (
        'a ZWNJ is removed, a space is kept',
        '\u06A9\u062A\u0627\u0628 \u0647\u0627 \u0648 \u06A9\u062A\u0627\u0628\u200C\u0647\u0627',
        '\u06A9\u062A\u0627\u0628 \u0647\u0627 \u0648 \u06A9\u062A\u0627\u0628\u0647\u0627',
        false
      ),
      ('a line break is a space', 'Ab\nCd', 'ab cd', false),
      ('the empty string', '', '', false),
      ('only spaces', '   ', '', false),
      ('only kashidas', '\u0640\u0640\u0640', '', false),
      (
        'alef variants and digits',
        '\u0622\u0628 \u06F1\u06F2\u06F3 \u0627\u0628 123',
        '\u0627\u0628 123 \u0627\u0628 123',
        false
      ),
      (
        'spaces removed with ignoreSpaces',
        '\u06A9\u062A\u0627\u0628 \u0647\u0627',
        '\u06A9\u062A\u0627\u0628\u0647\u0627',
        true
      ),
      (
        'a ZWNJ and spaces with ignoreSpaces',
        '\u06A9\u062A\u0627\u0628\u200C \u0647\u0627 \u0648  \u062F\u06CC\u06AF\u0631',
        '\u06A9\u062A\u0627\u0628\u0647\u0627\u0648\u062F\u06CC\u06AF\u0631',
        true
      ),
      ('Latin words with ignoreSpaces', 'Hello World', 'helloworld', true),
    ];
    for (final (name, input, expected, ignoreSpaces) in cases) {
      test(name, () {
        expect(persianSearchKey(input, ignoreSpaces: ignoreSpaces), expected);
      });
    }

    const groups = <(String, List<String>, String, bool)>[
      (
        'spelling variants of \u06A9\u062A\u0627\u0628\u200C\u0647\u0627',
        [
          '\u06A9\u062A\u0627\u0628\u200C\u0647\u0627',
          '\u0643\u062A\u0627\u0628\u0647\u0627',
          '\u06A9\u062A\u0640\u0627\u0628\u0647\u0627',
          '\u06A9\u062A\u0627\u0628\u0647\u064E\u0627',
          '\u06A9\u062A\u0627\u0628\u0647\u0627'
        ],
        '\u06A9\u062A\u0627\u0628\u0647\u0627',
        false
      ),
      (
        'space, ZWNJ or nothing between \u06A9\u062A\u0627\u0628 and \u0647\u0627, ignoring spaces',
        [
          '\u06A9\u062A\u0627\u0628 \u0647\u0627',
          '\u06A9\u062A\u0627\u0628\u200C\u0647\u0627',
          '\u06A9\u062A\u0627\u0628\u0647\u0627',
          '\u0643\u062A\u0627\u0628  \u0647\u0627'
        ],
        '\u06A9\u062A\u0627\u0628\u0647\u0627',
        true
      ),
      (
        'alef with and without madda',
        ['\u0622\u0628', '\u0627\u0628', '\u0671\u0628'],
        '\u0627\u0628',
        false
      ),
      (
        'digit styles',
        ['\u06F1\u06F2\u06F3', '\u0661\u0662\u0663', '123'],
        '123',
        false
      ),
      (
        'hamza above and heh with hamza',
        [
          '\u062E\u0627\u0646\u0647\u0654',
          '\u062E\u0627\u0646\u0647',
          '\u062E\u0627\u0646\u06C0'
        ],
        '\u062E\u0627\u0646\u0647',
        false
      ),
      ('letter case', ['Hello', 'HELLO', 'hello'], 'hello', false),
      (
        'shaped and ordinary letters',
        [
          '\uFEB3\uFEE0\uFE8E\uFEE1',
          '\u0633\u0644\u0627\u0645',
          '\u0633\u0644\u0627\uFEE1'
        ],
        '\u0633\u0644\u0627\u0645',
        false
      ),
      (
        'yeh variants',
        [
          '\u0639\u0644\u06CC',
          '\u0639\u0644\u064A',
          '\u0639\u064E\u0644\u0650\u064A\u0651',
          '\u0639\u0644\u0649\u0670'
        ],
        '\u0639\u0644\u06CC',
        false
      ),
    ];
    for (final (name, variants, expected, ignoreSpaces) in groups) {
      test('same key: $name', () {
        for (final variant in variants) {
          expect(
              persianSearchKey(variant, ignoreSpaces: ignoreSpaces), expected);
        }
      });
    }

    test('a key is already in its own normal form', () {
      for (final input in [
        '\u0645\u064F\u062D\u064E\u0645\u064E\u0651\u062F',
        '\u06A9\u0640\u062A\u0640\u0627\u0628',
        '\u06A9\u062A\u0627\u0628\u200C\u0647\u0627',
        'a\u200Db\u200Ec\u200Fd',
        '\u202Aa\u202Eb\u2066c\u2069',
        '\u00ADx\uFEFFy',
        '\u062E\u0627\u0646\u0647\u0654',
        '\u06C0',
        '\u0631\u062D\u0645\u0629',
        '\u0622\u0628',
        '\u0623\u062D\u0645\u062F \u0625\u0633\u0644\u0627\u0645',
        '\u0671\u0644\u0644\u0647',
        'a\u00A0b',
        '\u06F0\u06F1\u06F2\u06F3\u06F4\u06F5\u06F6\u06F7\u06F8\u06F9',
        '\u0660\u0661\u0662\u0663\u0664\u0665\u0666\u0667\u0668\u0669',
        '0123456789',
        'Hello World',
        '',
        '\u0643\u064A',
        '\u0647\u0670\u0630\u0627',
        '\u0633\u0644\u0627\u0645 \u062F\u0646\u06CC\u0627',
        '\u0622\u0627',
        '\u0626\u0624\u0621',
        '\u0633\u0644\u0627\u0645\u060C \u062F\u0646\u06CC\u0627\u061F !',
        '\u064B\u0640\u200C',
        '\u0643\u062A\u0627\u0628 \u0639\u0644\u064A',
        '\uFEB3\uFEE0\uFE8E\uFEE1',
        '\uFE8D\uFBFE\uFEAE\uFE8D\uFEE5',
        '\uFEEB\uFED4\uFE98\uFEEA',
        '\u0643\u064F\u062A\u0640\u0627\u0628\u200C\u0647\u0627 \u0661\u0662\u0663',
        '\u0639\u064E\u0644\u0650\u064A\u0651',
        '\uFEFB',
        '\u0645\u06CC\u200C\u0631\u0648\u0645',
        'iPhone \u06F1\u06F5 \u0648 \u06AF\u0648\u0634\u06CC',
        '  Hello   World  ',
        '\u06A9\u062A\u0627\u0628  \u0647\u0627',
        '\u06A9\u062A\u0627\u0628 \u0647\u0627 \u0648 \u06A9\u062A\u0627\u0628\u200C\u0647\u0627',
        'Ab\nCd',
        '',
        '   '
      ]) {
        for (final ignoreSpaces in [false, true]) {
          final once = persianSearchKey(input, ignoreSpaces: ignoreSpaces);
          expect(persianSearchKey(once, ignoreSpaces: ignoreSpaces), once);
        }
      }
    });

    test('searching with the keys finds spelling variants', () {
      final title = persianSearchKey(
          '\u06A9\u062A\u0627\u0628\u200C\u0647\u0627 \u0648 \u0645\u062C\u0644\u0647\u200C\u0647\u0627');
      expect(
          title.contains(
              persianSearchKey('\u0643\u062A\u0627\u0628\u0647\u0627')),
          isTrue);
      expect(
          title.contains(
              persianSearchKey('\u0645\u062C\u0644\u0647\u064E\u0647\u0627')),
          isTrue);
      expect(
          title.contains(
              persianSearchKey('\u0631\u0648\u0632\u0646\u0627\u0645\u0647')),
          isFalse);
    });
  });
}
