// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. Expected values come from Virastar (npm 0.22.1) with only the matching option enabled
// (see tool/virastar_reference.js), except where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const cases0 = <(String, String, String)>[
    (
      'heh, ZWNJ and hamza on yeh then a space',
      '\u062E\u0627\u0646\u0647\u200C\u0626\u06CC ',
      '\u062E\u0627\u0646\u0647\u200C\u0627\u06CC '
    ),
    (
      'heh, ZWNJ and yeh-yeh then a space',
      '\u062E\u0627\u0646\u0647\u200C\u06CC\u06CC ',
      '\u062E\u0627\u0646\u0647\u200C\u0627\u06CC '
    ),
    (
      'hamza on yeh at the end of the text',
      '\u062E\u0627\u0646\u0647\u200C\u0626\u06CC',
      '\u062E\u0627\u0646\u0647\u200C\u0627\u06CC'
    ),
    (
      'yeh-yeh at the end of the text',
      '\u062E\u0627\u0646\u0647\u200C\u06CC\u06CC',
      '\u062E\u0627\u0646\u0647\u200C\u0627\u06CC'
    ),
    (
      'yeh-yeh before a dot is kept',
      '\u06A9\u062A\u0627\u0628\u200C\u06CC\u06CC.',
      '\u06A9\u062A\u0627\u0628\u200C\u06CC\u06CC.'
    ),
    (
      'a space instead of the ZWNJ is kept',
      '\u062E\u0627\u0646\u0647 \u0626\u06CC ',
      '\u062E\u0627\u0646\u0647 \u0626\u06CC '
    ),
    (
      'already \u0627\u06CC',
      '\u062E\u0627\u0646\u0647\u200C\u0627\u06CC ',
      '\u062E\u0627\u0646\u0647\u200C\u0627\u06CC '
    ),
    (
      'left-to-right mark instead of the ZWNJ',
      '\u062E\u0627\u0646\u0647\u200E\u06CC\u06CC ',
      '\u062E\u0627\u0646\u0647\u200C\u0627\u06CC '
    ),
    (
      'three yehs',
      '\u062E\u0627\u0646\u0647\u200C\u06CC\u06CC\u06CC ',
      '\u062E\u0627\u0646\u0647\u200C\u06CC\u06CC\u06CC '
    ),
  ];

  group('FixSuffixMiscRule', () {
    const rule = FixSuffixMiscRule();
    for (final (name, input, expected) in cases0) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
