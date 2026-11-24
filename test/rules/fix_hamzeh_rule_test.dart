// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. The hamza-above style is checked against Virastar (npm 0.22.1) with fix_hamzeh; the ZWNJ-yeh
// style against fix_suffix_spacing, run with the suffix rule after it.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const cases0 = <(String, String, String)>[
    (
      'heh, space and yeh',
      '\u062E\u0627\u0646\u0647 \u06CC \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u0654 \u0645\u0646'
    ),
    (
      'heh, ZWNJ and yeh',
      '\u062E\u0627\u0646\u0647\u200C\u06CC \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u0654 \u0645\u0646'
    ),
    (
      'heh, space and a standalone hamza',
      '\u062E\u0627\u0646\u0647 \u0621 \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u0654 \u0645\u0646'
    ),
    (
      'heh with a maddah above',
      '\u062E\u0627\u0646\u0647\u0653 \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u0654 \u0645\u0646'
    ),
    ('the precomposed heh with yeh above', '\u06C0', '\u0647\u0654'),
    (
      'differs from npm 0.22.1 (GitHub master converts U+06C3): heh goal with a hook (U+06C3)',
      '\u06C3',
      '\u0629'
    ),
    (
      'Arabic teh marbuta',
      '\u0631\u062D\u0645\u0629 \u0627\u0644\u0644\u0647',
      '\u0631\u062D\u0645\u0629 \u0627\u0644\u0644\u0647'
    ),
    (
      'teh marbuta at the end of the text',
      '\u0631\u062D\u0645\u0629',
      '\u0631\u062D\u0645\u0629'
    ),
    (
      'heh and yeh at the end of the text',
      '\u062E\u0627\u0646\u0647 \u06CC',
      '\u062E\u0627\u0646\u0647\u0654'
    ),
    ('a plain word', '\u062E\u0627\u0646\u0647', '\u062E\u0627\u0646\u0647'),
    (
      'a heh standing alone',
      '\u0627\u0648 \u0647 \u06CC \u0628',
      '\u0627\u0648 \u0647 \u06CC \u0628'
    ),
    (
      'Arabic yeh after heh',
      '\u062E\u0627\u0646\u0647 \u064A \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u0654 \u0645\u0646'
    ),
    (
      'left-to-right mark between heh and yeh',
      '\u062E\u0627\u0646\u0647\u200E \u06CC \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u0654 \u0645\u0646'
    ),
    (
      'two spaces on each side',
      '\u062E\u0627\u0646\u0647  \u06CC  \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u0654  \u0645\u0646'
    ),
    (
      'already heh with hamza above',
      '\u062E\u0627\u0646\u0647\u0654 \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u0654 \u0645\u0646'
    ),
    (
      'space and ZWNJ between heh and yeh',
      '\u062E\u0627\u0646\u0647 \u200C\u06CC \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u0654 \u0645\u0646'
    ),
    (
      'differs from npm 0.22.1 (GitHub master converts U+06C3): U+06C3 followed by text',
      '\u06C3 \u0645\u0646',
      '\u0629 \u0645\u0646'
    ),
    (
      'precomposed heh inside a word',
      '\u06A9\u062A\u0627\u0628\u06C0 \u0645\u0646',
      '\u06A9\u062A\u0627\u0628\u0647\u0654 \u0645\u0646'
    ),
    (
      'heh and a standalone hamza at the end',
      '\u062E\u0627\u0646\u0647 \u0621',
      '\u062E\u0627\u0646\u0647\u0654'
    ),
    (
      'heh and a hamza on yeh',
      '\u062E\u0627\u0646\u0647 \u0626\u06CC',
      '\u062E\u0627\u0646\u0647 \u0626\u06CC'
    ),
  ];

  const cases1 = <(String, String, String)>[
    (
      'heh, space and yeh',
      '\u062E\u0627\u0646\u0647 \u06CC \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u0654 \u0645\u0646'
    ),
    (
      'heh, ZWNJ and yeh',
      '\u062E\u0627\u0646\u0647\u200C\u06CC \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u0654 \u0645\u0646'
    ),
    (
      'heh, space and a standalone hamza',
      '\u062E\u0627\u0646\u0647 \u0621 \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u0654 \u0645\u0646'
    ),
    (
      'heh with a maddah above',
      '\u062E\u0627\u0646\u0647\u0653 \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u0654 \u0645\u0646'
    ),
    ('the precomposed heh with yeh above', '\u06C0', '\u0647\u0654'),
    (
      'differs from npm 0.22.1 (GitHub master converts U+06C3): heh goal with a hook (U+06C3)',
      '\u06C3',
      '\u0629'
    ),
    (
      'Arabic teh marbuta',
      '\u0631\u062D\u0645\u0629 \u0627\u0644\u0644\u0647',
      '\u0631\u062D\u0645\u0647\u0654 \u0627\u0644\u0644\u0647'
    ),
    (
      'teh marbuta at the end of the text',
      '\u0631\u062D\u0645\u0629',
      '\u0631\u062D\u0645\u0647\u0654'
    ),
    (
      'heh and yeh at the end of the text',
      '\u062E\u0627\u0646\u0647 \u06CC',
      '\u062E\u0627\u0646\u0647\u0654'
    ),
    ('a plain word', '\u062E\u0627\u0646\u0647', '\u062E\u0627\u0646\u0647'),
    (
      'a heh standing alone',
      '\u0627\u0648 \u0647 \u06CC \u0628',
      '\u0627\u0648 \u0647 \u06CC \u0628'
    ),
    (
      'Arabic yeh after heh',
      '\u062E\u0627\u0646\u0647 \u064A \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u0654 \u0645\u0646'
    ),
    (
      'left-to-right mark between heh and yeh',
      '\u062E\u0627\u0646\u0647\u200E \u06CC \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u0654 \u0645\u0646'
    ),
    (
      'two spaces on each side',
      '\u062E\u0627\u0646\u0647  \u06CC  \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u0654  \u0645\u0646'
    ),
    (
      'already heh with hamza above',
      '\u062E\u0627\u0646\u0647\u0654 \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u0654 \u0645\u0646'
    ),
    (
      'space and ZWNJ between heh and yeh',
      '\u062E\u0627\u0646\u0647 \u200C\u06CC \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u0654 \u0645\u0646'
    ),
    (
      'differs from npm 0.22.1 (GitHub master converts U+06C3): U+06C3 followed by text',
      '\u06C3 \u0645\u0646',
      '\u0629 \u0645\u0646'
    ),
    (
      'precomposed heh inside a word',
      '\u06A9\u062A\u0627\u0628\u06C0 \u0645\u0646',
      '\u06A9\u062A\u0627\u0628\u0647\u0654 \u0645\u0646'
    ),
    (
      'heh and a standalone hamza at the end',
      '\u062E\u0627\u0646\u0647 \u0621',
      '\u062E\u0627\u0646\u0647\u0654'
    ),
    (
      'heh and a hamza on yeh',
      '\u062E\u0627\u0646\u0647 \u0626\u06CC',
      '\u062E\u0627\u0646\u0647 \u0626\u06CC'
    ),
  ];

  const cases2 = <(String, String, String)>[
    (
      'heh, space and yeh',
      '\u062E\u0627\u0646\u0647 \u06CC \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u200C\u06CC \u0645\u0646'
    ),
    (
      'heh, ZWNJ and yeh',
      '\u062E\u0627\u0646\u0647\u200C\u06CC \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u200C\u06CC \u0645\u0646'
    ),
    (
      'heh, space and a standalone hamza',
      '\u062E\u0627\u0646\u0647 \u0621 \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u200C\u06CC \u0645\u0646'
    ),
    (
      'heh with a maddah above',
      '\u062E\u0627\u0646\u0647\u0653 \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u0653 \u0645\u0646'
    ),
    ('the precomposed heh with yeh above', '\u06C0', '\u06C0'),
    ('heh goal with a hook (U+06C3)', '\u06C3', '\u06C3'),
    (
      'Arabic teh marbuta',
      '\u0631\u062D\u0645\u0629 \u0627\u0644\u0644\u0647',
      '\u0631\u062D\u0645\u0629 \u0627\u0644\u0644\u0647'
    ),
    (
      'teh marbuta at the end of the text',
      '\u0631\u062D\u0645\u0629',
      '\u0631\u062D\u0645\u0629'
    ),
    (
      'heh and yeh at the end of the text',
      '\u062E\u0627\u0646\u0647 \u06CC',
      '\u062E\u0627\u0646\u0647\u200C\u06CC'
    ),
    ('a plain word', '\u062E\u0627\u0646\u0647', '\u062E\u0627\u0646\u0647'),
    (
      'a heh standing alone',
      '\u0627\u0648 \u0647 \u06CC \u0628',
      '\u0627\u0648 \u0647 \u06CC \u0628'
    ),
    (
      'Arabic yeh after heh',
      '\u062E\u0627\u0646\u0647 \u064A \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u200C\u06CC \u0645\u0646'
    ),
    (
      'left-to-right mark between heh and yeh',
      '\u062E\u0627\u0646\u0647\u200E \u06CC \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u200E \u06CC \u0645\u0646'
    ),
    (
      'two spaces on each side',
      '\u062E\u0627\u0646\u0647  \u06CC  \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u200C\u06CC  \u0645\u0646'
    ),
    (
      'already heh with hamza above',
      '\u062E\u0627\u0646\u0647\u0654 \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u200C\u06CC \u0645\u0646'
    ),
    (
      'space and ZWNJ between heh and yeh',
      '\u062E\u0627\u0646\u0647 \u200C\u06CC \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u200C\u06CC \u0645\u0646'
    ),
    ('U+06C3 followed by text', '\u06C3 \u0645\u0646', '\u06C3 \u0645\u0646'),
    (
      'precomposed heh inside a word',
      '\u06A9\u062A\u0627\u0628\u06C0 \u0645\u0646',
      '\u06A9\u062A\u0627\u0628\u06C0 \u0645\u0646'
    ),
    (
      'heh and a standalone hamza at the end',
      '\u062E\u0627\u0646\u0647 \u0621',
      '\u062E\u0627\u0646\u0647\u200C\u06CC'
    ),
    (
      'heh and a hamza on yeh',
      '\u062E\u0627\u0646\u0647 \u0626\u06CC',
      '\u062E\u0627\u0646\u0647 \u0626\u06CC'
    ),
  ];

  const cases3 = <(String, String, String)>[
    (
      'heh, space and yeh',
      '\u062E\u0627\u0646\u0647 \u06CC \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u200C\u06CC \u0645\u0646'
    ),
    (
      'heh, ZWNJ and yeh',
      '\u062E\u0627\u0646\u0647\u200C\u06CC \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u200C\u06CC \u0645\u0646'
    ),
    (
      'heh, space and a standalone hamza',
      '\u062E\u0627\u0646\u0647 \u0621 \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u200C\u06CC \u0645\u0646'
    ),
    (
      'heh with a maddah above',
      '\u062E\u0627\u0646\u0647\u0653 \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u0653 \u0645\u0646'
    ),
    ('the precomposed heh with yeh above', '\u06C0', '\u06C0'),
    ('heh goal with a hook (U+06C3)', '\u06C3', '\u06C3'),
    (
      'Arabic teh marbuta',
      '\u0631\u062D\u0645\u0629 \u0627\u0644\u0644\u0647',
      '\u0631\u062D\u0645\u0647\u200C\u06CC \u0627\u0644\u0644\u0647'
    ),
    (
      'teh marbuta at the end of the text',
      '\u0631\u062D\u0645\u0629',
      '\u0631\u062D\u0645\u0647\u200C\u06CC'
    ),
    (
      'heh and yeh at the end of the text',
      '\u062E\u0627\u0646\u0647 \u06CC',
      '\u062E\u0627\u0646\u0647\u200C\u06CC'
    ),
    ('a plain word', '\u062E\u0627\u0646\u0647', '\u062E\u0627\u0646\u0647'),
    (
      'a heh standing alone',
      '\u0627\u0648 \u0647 \u06CC \u0628',
      '\u0627\u0648 \u0647 \u06CC \u0628'
    ),
    (
      'Arabic yeh after heh',
      '\u062E\u0627\u0646\u0647 \u064A \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u200C\u06CC \u0645\u0646'
    ),
    (
      'left-to-right mark between heh and yeh',
      '\u062E\u0627\u0646\u0647\u200E \u06CC \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u200E \u06CC \u0645\u0646'
    ),
    (
      'two spaces on each side',
      '\u062E\u0627\u0646\u0647  \u06CC  \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u200C\u06CC  \u0645\u0646'
    ),
    (
      'already heh with hamza above',
      '\u062E\u0627\u0646\u0647\u0654 \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u200C\u06CC \u0645\u0646'
    ),
    (
      'space and ZWNJ between heh and yeh',
      '\u062E\u0627\u0646\u0647 \u200C\u06CC \u0645\u0646',
      '\u062E\u0627\u0646\u0647\u200C\u06CC \u0645\u0646'
    ),
    ('U+06C3 followed by text', '\u06C3 \u0645\u0646', '\u06C3 \u0645\u0646'),
    (
      'precomposed heh inside a word',
      '\u06A9\u062A\u0627\u0628\u06C0 \u0645\u0646',
      '\u06A9\u062A\u0627\u0628\u06C0 \u0645\u0646'
    ),
    (
      'heh and a standalone hamza at the end',
      '\u062E\u0627\u0646\u0647 \u0621',
      '\u062E\u0627\u0646\u0647\u200C\u06CC'
    ),
    (
      'heh and a hamza on yeh',
      '\u062E\u0627\u0646\u0647 \u0626\u06CC',
      '\u062E\u0627\u0646\u0647 \u0626\u06CC'
    ),
  ];

  group('FixHamzehRule with hamza above', () {
    const rule = FixHamzehRule();
    for (final (name, input, expected) in cases0) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });

  group('FixHamzehRule with hamza above and teh marbuta', () {
    const rule = FixHamzehRule(arabicTehMarbuta: true);
    for (final (name, input, expected) in cases1) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });

  group('FixHamzehRule with ZWNJ and yeh', () {
    const rule = FixHamzehRule(style: HamzehStyle.zwnjYeh);
    for (final (name, input, expected) in cases2) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });

  group('FixHamzehRule with ZWNJ, yeh and teh marbuta', () {
    const rule =
        FixHamzehRule(style: HamzehStyle.zwnjYeh, arabicTehMarbuta: true);
    for (final (name, input, expected) in cases3) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
