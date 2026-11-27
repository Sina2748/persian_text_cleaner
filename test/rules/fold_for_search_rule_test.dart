// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. These expectations are written from the rule's own description (there is no Virastar
// option to compare with); see the doc comment of FoldForSearchRule.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = FoldForSearchRule();

  const cases = <(String, String, String)>[
    (
      'diacritics are removed',
      '\u0645\u064F\u062D\u064E\u0645\u064E\u0651\u062F',
      '\u0645\u062D\u0645\u062F'
    ),
    (
      'kashidas are removed',
      '\u06A9\u0640\u062A\u0640\u0627\u0628',
      '\u06A9\u062A\u0627\u0628'
    ),
    (
      'a ZWNJ is removed',
      '\u06A9\u062A\u0627\u0628\u200C\u0647\u0627',
      '\u06A9\u062A\u0627\u0628\u0647\u0627'
    ),
    ('ZWJ and direction marks are removed', 'a\u200Db\u200Ec\u200Fd', 'abcd'),
    (
      'direction embeddings and isolates are removed',
      '\u202Aa\u202Eb\u2066c\u2069',
      'abc'
    ),
    ('soft hyphen and byte order mark are removed', '\u00ADx\uFEFFy', 'xy'),
    (
      'the hamza above a heh is removed',
      '\u062E\u0627\u0646\u0647\u0654',
      '\u062E\u0627\u0646\u0647'
    ),
    ('heh with a hamza above becomes heh', '\u06C0', '\u0647'),
    (
      'teh marbuta becomes heh',
      '\u0631\u062D\u0645\u0629',
      '\u0631\u062D\u0645\u0647'
    ),
    ('alef with madda becomes alef', '\u0622\u0628', '\u0627\u0628'),
    (
      'alef with hamza above and below',
      '\u0623\u062D\u0645\u062F \u0625\u0633\u0644\u0627\u0645',
      '\u0627\u062D\u0645\u062F \u0627\u0633\u0644\u0627\u0645'
    ),
    (
      'alef wasla becomes alef',
      '\u0671\u0644\u0644\u0647',
      '\u0627\u0644\u0644\u0647'
    ),
    ('a no-break space becomes a space', 'a\u00A0b', 'a b'),
    (
      'Persian digits become English digits',
      '\u06F0\u06F1\u06F2\u06F3\u06F4\u06F5\u06F6\u06F7\u06F8\u06F9',
      '0123456789'
    ),
    (
      'Arabic-Indic digits become English digits',
      '\u0660\u0661\u0662\u0663\u0664\u0665\u0666\u0667\u0668\u0669',
      '0123456789'
    ),
    ('English digits are kept', '0123456789', '0123456789'),
    ('Latin text is kept', 'Hello World', 'Hello World'),
    ('the empty string', '', ''),
    (
      'Arabic kaf and yeh are not converted by this rule',
      '\u0643\u064A',
      '\u0643\u064A'
    ),
    (
      'a superscript alef is removed',
      '\u0647\u0670\u0630\u0627',
      '\u0647\u0630\u0627'
    ),
    (
      'ordinary Persian is kept',
      '\u0633\u0644\u0627\u0645 \u062F\u0646\u06CC\u0627',
      '\u0633\u0644\u0627\u0645 \u062F\u0646\u06CC\u0627'
    ),
    ('alef with madda next to a plain alef', '\u0622\u0627', '\u0627\u0627'),
    (
      'other letters with hamza are kept',
      '\u0626\u0624\u0621',
      '\u0626\u0624\u0621'
    ),
    (
      'punctuation is kept',
      '\u0633\u0644\u0627\u0645\u060C \u062F\u0646\u06CC\u0627\u061F !',
      '\u0633\u0644\u0627\u0645\u060C \u062F\u0646\u06CC\u0627\u061F !'
    ),
    ('only marks', '\u064B\u0640\u200C', ''),
  ];

  group('FoldForSearchRule', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }

    test('applying it twice gives the same result as once', () {
      for (final (_, input, _) in cases) {
        final once = rule.apply(input);
        expect(rule.apply(once), once);
      }
    });
  });
}
