// Non-ASCII text in this file is written as \u escapes on purpose: Arabic and
// Persian letters (and invisible characters such as ZWNJ) often look identical
// on screen. Expected values come from Virastar (GitHub master, which has the code-block and
// inline-code options that the npm release 0.22.1 lacks) with only the matching
// option enabled, except where a test says it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = NormalizeMarkdownListsRule();

  const cases = <(String, String, String)>[
    ('middle dots become dashes', '\u00B7 one\n\u00B7 two', '- one\n- two'),
    ('a middle dot after a line', 'a\n\u00B7 b', 'a\n- b'),
    (
      'differs from Virastar (it skips the first line of the text): star items with a blank line',
      '*a\n\n*b',
      '*a\n*b'
    ),
    (
      'differs from Virastar (it skips the first line of the text): star items with several blank lines',
      '* a\n\n\n* b\n\n* c',
      '* a\n* b\n* c'
    ),
    (
      'differs from Virastar (it skips the first line of the text): dash items with a blank line',
      '- a\n\n- b',
      '- a\n- b'
    ),
    (
      'differs from Virastar (it skips the first line of the text): headings with a blank line',
      '# a\n\n# b',
      '# a\n# b'
    ),
    ('star items without a blank line', '* a\n* b', '* a\n* b'),
    ('star items after a paragraph', 'x\n\n* a\n\n* b', 'x\n\n* a\n* b'),
    ('a middle dot and a space only', '\u00B7 ', '- '),
    ('a middle dot and a line break', '\u00B7\nfoo', '- foo'),
    (
      'items separated by a paragraph',
      '* a\n\nsome text\n\n* b',
      '* a\n\nsome text\n\n* b'
    ),
    ('a star without a space', '*a', '*a'),
    (
      'differs from Virastar (it skips the first line of the text): dash items with many blank lines',
      '- a\n\n\n\n- b\n- c',
      '- a\n- b\n- c'
    ),
    ('numbered items are left alone', '1. a\n\n2. b', '1. a\n\n2. b'),
    ('plus items are left alone', '+ a\n\n+ b', '+ a\n\n+ b'),
  ];

  group('NormalizeMarkdownListsRule', () {
    for (final (name, input, expected) in cases) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
