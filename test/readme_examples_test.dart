// The examples of the README, so that they cannot drift from what the code does.
// Non-ASCII text is written as \u escapes on purpose: Arabic and Persian letters
// often look identical on screen.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  group('README', () {
    const cases = <(String, String, String)>[
      (
        'prefixes, suffixes and hamzeh',
        '\u0627\u0648 \u0645\u06CC \u0631\u0648\u062F \u0648 \u06A9\u062A\u0627\u0628 \u0647\u0627 \u0631\u0627 \u0645\u06CC \u062E\u0648\u0627\u0646\u062F , \u0648 \u062E\u0627\u0646\u0647 \u06CC \u0645\u0646 \u0628\u0632\u0631\u06AF \u062A\u0631 \u0627\u0633\u062A.',
        '\u0627\u0648 \u0645\u06CC\u200C\u0631\u0648\u062F \u0648 \u06A9\u062A\u0627\u0628\u200C\u0647\u0627 \u0631\u0627 \u0645\u06CC\u200C\u062E\u0648\u0627\u0646\u062F\u060C \u0648 \u062E\u0627\u0646\u0647\u0654 \u0645\u0646 \u0628\u0632\u0631\u06AF\u200C\u062A\u0631 \u0627\u0633\u062A.'
      ),
      (
        'inline code',
        '\u0627\u0632 \u062F\u0633\u062A\u0648\u0631 `npm install` \u0627\u0633\u062A\u0641\u0627\u062F\u0647 \u06A9\u0646\u06CC\u062F , \u0633\u067E\u0633 `npm start` \u0631\u0627 \u0628\u0632\u0646\u06CC\u062F.',
        '\u0627\u0632 \u062F\u0633\u062A\u0648\u0631 `npm install` \u0627\u0633\u062A\u0641\u0627\u062F\u0647 \u06A9\u0646\u06CC\u062F\u060C \u0633\u067E\u0633 `npm start` \u0631\u0627 \u0628\u0632\u0646\u06CC\u062F.'
      ),
      (
        'entities',
        '\u0642\u06CC\u0645\u062A 1,000&nbsp;\u062A\u0648\u0645\u0627\u0646 \u0648 &quot;\u0646\u0642\u0644 \u0642\u0648\u0644&quot; \u0648 &amp; \u0639\u0644\u0627\u0645\u062A',
        '\u0642\u06CC\u0645\u062A \u06F1\u066C\u06F0\u06F0\u06F0&nbsp;\u062A\u0648\u0645\u0627\u0646 \u0648 \u00AB\u0646\u0642\u0644 \u0642\u0648\u0644\u00BB \u0648 &amp; \u0639\u0644\u0627\u0645\u062A'
      ),
      (
        'time, date, code and URL',
        '\u0633\u0627\u0639\u062A 12:30 \u0648 \u062A\u0627\u0631\u06CC\u062E 05-01-2024 \u0648 `code,1.5` \u0648 http://a.b/c.d, \u062A\u0645\u0627\u0645',
        '\u0633\u0627\u0639\u062A \u06F1\u06F2:\u06F3\u06F0 \u0648 \u062A\u0627\u0631\u06CC\u062E \u06F2\u06F0\u06F2\u06F4/\u06F0\u06F1/\u06F0\u06F5 \u0648 `code,1.5` \u0648 http://a.b/c.d, \u062A\u0645\u0627\u0645'
      ),
    ];
    for (final (name, input, expected) in cases) {
      test(name, () => expect(PersianCleaner.standard.clean(input), expected));
    }

    test('the search example finds a spelling variant', () {
      final title =
          persianSearchKey('\u06A9\u062A\u0627\u0628\u200C\u0647\u0627');
      final query = persianSearchKey('\u0643\u062A\u0627\u0628\u0647\u0627');
      expect(title.contains(query), isTrue);
    });

    test('ignoreSpaces joins three spellings of one word', () {
      final keys = {
        for (final text in [
          '\u06A9\u062A\u0627\u0628 \u0647\u0627',
          '\u06A9\u062A\u0627\u0628\u200C\u0647\u0627',
          '\u06A9\u062A\u0627\u0628\u0647\u0627'
        ])
          persianSearchKey(text, ignoreSpaces: true),
      };
      expect(keys, hasLength(1));
    });

    test('Arabic kaf and yeh are different characters from the Persian ones',
        () {
      const arabic = '\u0643\u064A';
      const persian = '\u06A9\u06CC';
      expect(arabic == persian, isFalse);
      expect(PersianCleaner.standard.clean(arabic), persian);
    });
  });
}
