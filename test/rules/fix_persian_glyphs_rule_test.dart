// Non-ASCII text in this file is written as \u escapes on purpose: the whole
// point of this rule is that shaped Arabic letters look like ordinary ones.
// Expected values come from Virastar (GitHub master, and the npm release 0.22.1,
// which agree) with only fix_persian_glyphs enabled, except where a test says
// it differs from Virastar.
import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

void main() {
  const rule = FixPersianGlyphsRule();

  // One case for every presentation form the rule knows.
  const forms = <(String, String, String)>[
    ('U+FEEB becomes U+200C U+0647', '\uFEEB', '\u200C\u0647'),
    ('U+FEF0 becomes U+06CC U+200C', '\uFEF0', '\u06CC\u200C'),
    ('U+FEF2 becomes U+06CC U+200C', '\uFEF2', '\u06CC\u200C'),
    ('differs from Virastar: U+FE84 becomes U+0623', '\uFE84', '\u0623'),
    ('differs from Virastar: U+FE83 becomes U+0623', '\uFE83', '\u0623'),
    ('differs from Virastar: U+FE81 becomes U+0622', '\uFE81', '\u0622'),
    ('differs from Virastar: U+FE82 becomes U+0622', '\uFE82', '\u0622'),
    ('differs from Virastar: U+FE87 becomes U+0625', '\uFE87', '\u0625'),
    ('differs from Virastar: U+FE88 becomes U+0625', '\uFE88', '\u0625'),
    ('U+FE8E becomes U+0627', '\uFE8E', '\u0627'),
    ('U+0627 becomes U+0627', '\u0627', '\u0627'),
    ('U+FE8F becomes U+0628', '\uFE8F', '\u0628'),
    ('U+FE90 becomes U+0628', '\uFE90', '\u0628'),
    ('U+FE91 becomes U+0628', '\uFE91', '\u0628'),
    ('U+FE92 becomes U+0628', '\uFE92', '\u0628'),
    ('U+FB56 becomes U+067E', '\uFB56', '\u067E'),
    ('U+FB57 becomes U+067E', '\uFB57', '\u067E'),
    ('U+FB58 becomes U+067E', '\uFB58', '\u067E'),
    ('U+FB59 becomes U+067E', '\uFB59', '\u067E'),
    ('U+FE95 becomes U+062A', '\uFE95', '\u062A'),
    ('U+FE96 becomes U+062A', '\uFE96', '\u062A'),
    ('U+FE97 becomes U+062A', '\uFE97', '\u062A'),
    ('U+FE98 becomes U+062A', '\uFE98', '\u062A'),
    ('U+FE99 becomes U+062B', '\uFE99', '\u062B'),
    ('U+FE9A becomes U+062B', '\uFE9A', '\u062B'),
    ('U+FE9B becomes U+062B', '\uFE9B', '\u062B'),
    ('U+FE9C becomes U+062B', '\uFE9C', '\u062B'),
    ('U+FE9D becomes U+062C', '\uFE9D', '\u062C'),
    ('U+FE9E becomes U+062C', '\uFE9E', '\u062C'),
    ('U+FE9F becomes U+062C', '\uFE9F', '\u062C'),
    ('U+FEA0 becomes U+062C', '\uFEA0', '\u062C'),
    ('U+FB7A becomes U+0686', '\uFB7A', '\u0686'),
    ('U+FB7B becomes U+0686', '\uFB7B', '\u0686'),
    ('U+FB7C becomes U+0686', '\uFB7C', '\u0686'),
    ('U+FB7D becomes U+0686', '\uFB7D', '\u0686'),
    ('U+FEA1 becomes U+062D', '\uFEA1', '\u062D'),
    ('U+FEA2 becomes U+062D', '\uFEA2', '\u062D'),
    ('U+FEA3 becomes U+062D', '\uFEA3', '\u062D'),
    ('U+FEA4 becomes U+062D', '\uFEA4', '\u062D'),
    ('U+FEA5 becomes U+062E', '\uFEA5', '\u062E'),
    ('U+FEA6 becomes U+062E', '\uFEA6', '\u062E'),
    ('U+FEA7 becomes U+062E', '\uFEA7', '\u062E'),
    ('U+FEA8 becomes U+062E', '\uFEA8', '\u062E'),
    ('U+FEA9 becomes U+062F', '\uFEA9', '\u062F'),
    ('U+FEAA becomes U+062F', '\uFEAA', '\u062F'),
    ('U+FEAB becomes U+0630', '\uFEAB', '\u0630'),
    ('U+FEAC becomes U+0630', '\uFEAC', '\u0630'),
    ('U+FEAD becomes U+0631', '\uFEAD', '\u0631'),
    ('U+FEAE becomes U+0631', '\uFEAE', '\u0631'),
    ('U+FEAF becomes U+0632', '\uFEAF', '\u0632'),
    ('U+FEB0 becomes U+0632', '\uFEB0', '\u0632'),
    ('U+FB8A becomes U+0698', '\uFB8A', '\u0698'),
    ('U+FB8B becomes U+0698', '\uFB8B', '\u0698'),
    ('U+FEB1 becomes U+0633', '\uFEB1', '\u0633'),
    ('U+FEB2 becomes U+0633', '\uFEB2', '\u0633'),
    ('U+FEB3 becomes U+0633', '\uFEB3', '\u0633'),
    ('U+FEB4 becomes U+0633', '\uFEB4', '\u0633'),
    ('U+FEB5 becomes U+0634', '\uFEB5', '\u0634'),
    ('U+FEB6 becomes U+0634', '\uFEB6', '\u0634'),
    ('U+FEB7 becomes U+0634', '\uFEB7', '\u0634'),
    ('U+FEB8 becomes U+0634', '\uFEB8', '\u0634'),
    ('U+FEB9 becomes U+0635', '\uFEB9', '\u0635'),
    ('U+FEBA becomes U+0635', '\uFEBA', '\u0635'),
    ('U+FEBB becomes U+0635', '\uFEBB', '\u0635'),
    ('U+FEBC becomes U+0635', '\uFEBC', '\u0635'),
    ('U+FEBD becomes U+0636', '\uFEBD', '\u0636'),
    ('U+FEBE becomes U+0636', '\uFEBE', '\u0636'),
    ('U+FEBF becomes U+0636', '\uFEBF', '\u0636'),
    ('U+FEC0 becomes U+0636', '\uFEC0', '\u0636'),
    ('U+FEC1 becomes U+0637', '\uFEC1', '\u0637'),
    ('U+FEC2 becomes U+0637', '\uFEC2', '\u0637'),
    ('U+FEC3 becomes U+0637', '\uFEC3', '\u0637'),
    ('U+FEC4 becomes U+0637', '\uFEC4', '\u0637'),
    ('U+FEC5 becomes U+0638', '\uFEC5', '\u0638'),
    ('U+FEC6 becomes U+0638', '\uFEC6', '\u0638'),
    ('U+FEC7 becomes U+0638', '\uFEC7', '\u0638'),
    ('U+FEC8 becomes U+0638', '\uFEC8', '\u0638'),
    ('U+FEC9 becomes U+0639', '\uFEC9', '\u0639'),
    ('U+FECA becomes U+0639', '\uFECA', '\u0639'),
    ('U+FECB becomes U+0639', '\uFECB', '\u0639'),
    ('U+FECC becomes U+0639', '\uFECC', '\u0639'),
    ('U+FECD becomes U+063A', '\uFECD', '\u063A'),
    ('U+FECE becomes U+063A', '\uFECE', '\u063A'),
    ('U+FECF becomes U+063A', '\uFECF', '\u063A'),
    ('U+FED0 becomes U+063A', '\uFED0', '\u063A'),
    ('U+FED1 becomes U+0641', '\uFED1', '\u0641'),
    ('U+FED2 becomes U+0641', '\uFED2', '\u0641'),
    ('U+FED3 becomes U+0641', '\uFED3', '\u0641'),
    ('U+FED4 becomes U+0641', '\uFED4', '\u0641'),
    ('U+FED5 becomes U+0642', '\uFED5', '\u0642'),
    ('U+FED6 becomes U+0642', '\uFED6', '\u0642'),
    ('U+FED7 becomes U+0642', '\uFED7', '\u0642'),
    ('U+FED8 becomes U+0642', '\uFED8', '\u0642'),
    ('U+FB8E becomes U+06A9', '\uFB8E', '\u06A9'),
    ('U+FB8F becomes U+06A9', '\uFB8F', '\u06A9'),
    ('U+FB90 becomes U+06A9', '\uFB90', '\u06A9'),
    ('U+FB91 becomes U+06A9', '\uFB91', '\u06A9'),
    ('U+FED9 becomes U+06A9', '\uFED9', '\u06A9'),
    ('U+FEDA becomes U+06A9', '\uFEDA', '\u06A9'),
    ('U+FEDB becomes U+06A9', '\uFEDB', '\u06A9'),
    ('U+FEDC becomes U+06A9', '\uFEDC', '\u06A9'),
    ('U+FB92 becomes U+06AF', '\uFB92', '\u06AF'),
    ('U+FB93 becomes U+06AF', '\uFB93', '\u06AF'),
    ('U+FB94 becomes U+06AF', '\uFB94', '\u06AF'),
    ('U+FB95 becomes U+06AF', '\uFB95', '\u06AF'),
    ('U+FEDD becomes U+0644', '\uFEDD', '\u0644'),
    ('U+FEDE becomes U+0644', '\uFEDE', '\u0644'),
    ('U+FEDF becomes U+0644', '\uFEDF', '\u0644'),
    ('U+FEE0 becomes U+0644', '\uFEE0', '\u0644'),
    ('U+FEE1 becomes U+0645', '\uFEE1', '\u0645'),
    ('U+FEE2 becomes U+0645', '\uFEE2', '\u0645'),
    ('U+FEE3 becomes U+0645', '\uFEE3', '\u0645'),
    ('U+FEE4 becomes U+0645', '\uFEE4', '\u0645'),
    ('U+FEE5 becomes U+0646', '\uFEE5', '\u0646'),
    ('U+FEE6 becomes U+0646', '\uFEE6', '\u0646'),
    ('U+FEE7 becomes U+0646', '\uFEE7', '\u0646'),
    ('U+FEE8 becomes U+0646', '\uFEE8', '\u0646'),
    ('U+FEE9 becomes U+0647', '\uFEE9', '\u0647'),
    ('U+FEEA becomes U+0647', '\uFEEA', '\u0647'),
    ('U+FEEC becomes U+0647', '\uFEEC', '\u0647'),
    ('U+FBA4 becomes U+0647 U+0654', '\uFBA4', '\u0647\u0654'),
    ('U+FBA5 becomes U+0647 U+0654', '\uFBA5', '\u0647\u0654'),
    ('U+FEED becomes U+0648', '\uFEED', '\u0648'),
    ('U+FEEE becomes U+0648', '\uFEEE', '\u0648'),
    ('differs from Virastar: U+FE85 becomes U+0624', '\uFE85', '\u0624'),
    ('differs from Virastar: U+FE86 becomes U+0624', '\uFE86', '\u0624'),
    ('U+FBFC becomes U+06CC', '\uFBFC', '\u06CC'),
    ('U+FBFD becomes U+06CC', '\uFBFD', '\u06CC'),
    ('U+FBFE becomes U+06CC', '\uFBFE', '\u06CC'),
    ('U+FBFF becomes U+06CC', '\uFBFF', '\u06CC'),
    ('U+FEEF becomes U+06CC', '\uFEEF', '\u06CC'),
    ('U+FEF1 becomes U+06CC', '\uFEF1', '\u06CC'),
    ('U+FEF3 becomes U+06CC', '\uFEF3', '\u06CC'),
    ('U+FEF4 becomes U+06CC', '\uFEF4', '\u06CC'),
    ('U+FE89 becomes U+0626', '\uFE89', '\u0626'),
    ('U+FE8A becomes U+0626', '\uFE8A', '\u0626'),
    ('U+FE8B becomes U+0626', '\uFE8B', '\u0626'),
    ('U+FE8C becomes U+0626', '\uFE8C', '\u0626'),
    ('U+FEFC becomes U+0644 U+0627', '\uFEFC', '\u0644\u0627'),
    ('U+FEFA becomes U+FEF9', '\uFEFA', '\uFEF9'),
    ('U+FEF8 becomes U+FEF7', '\uFEF8', '\uFEF7'),
    ('U+FEF6 becomes U+FEF5', '\uFEF6', '\uFEF5'),
    ('U+01C3 becomes U+0021', '\u01C3', '!'),
    ('added (Virastar leaves it): U+FE80 becomes U+0621', '\uFE80', '\u0621'),
    ('added (Virastar leaves it): U+FE8D becomes U+0627', '\uFE8D', '\u0627'),
    ('added (Virastar leaves it): U+FE93 becomes U+0629', '\uFE93', '\u0629'),
    ('added (Virastar leaves it): U+FE94 becomes U+0629', '\uFE94', '\u0629'),
    (
      'added (Virastar leaves it): U+FEF5 becomes U+0644 U+0622',
      '\uFEF5',
      '\u0644\u0622'
    ),
    (
      'added (Virastar leaves it): U+FEF7 becomes U+0644 U+0623',
      '\uFEF7',
      '\u0644\u0623'
    ),
    (
      'added (Virastar leaves it): U+FEF9 becomes U+0644 U+0625',
      '\uFEF9',
      '\u0644\u0625'
    ),
    (
      'added (Virastar leaves it): U+FEFB becomes U+0644 U+0627',
      '\uFEFB',
      '\u0644\u0627'
    ),
  ];

  const words = <(String, String, String)>[
    (
      'shaped word 1 of 25',
      '\uFEB3\uFEE0\uFE8E\uFEE1',
      '\u0633\u0644\u0627\u0645'
    ),
    (
      'shaped word 2 of 25',
      '\uFEA9\uFEE7\uFBFF\uFE8E',
      '\u062F\u0646\u06CC\u0627'
    ),
    (
      'shaped word 3 of 25',
      '\uFB90\uFE98\uFE8E\uFE8F',
      '\u06A9\u062A\u0627\u0628'
    ),
    (
      'shaped word 4 of 25',
      '\uFEA7\uFE8E\uFEE7\uFEEA',
      '\u062E\u0627\u0646\u0647'
    ),
    (
      'shaped word 5 of 25',
      '\uFB58\uFE8E\uFEAD\uFEB3\uFBFD',
      '\u067E\u0627\u0631\u0633\u06CC'
    ),
    (
      'shaped word 6 of 25',
      '\uFB7C\uFB95\uFEEE\uFEE7\uFEEA',
      '\u0686\u06AF\u0648\u0646\u0647'
    ),
    (
      'differs from Virastar: shaped word 7 of 25',
      '\uFB8A\uFE8D\uFEDF\uFEEA',
      '\u0698\u0627\u0644\u0647'
    ),
    (
      'shaped word 8 of 25',
      '\uFED3\uFE8E\uFEAD\uFEB3\uFBFD',
      '\u0641\u0627\u0631\u0633\u06CC'
    ),
    (
      'shaped word 9 of 25',
      '\uFEE3\uFEAA\uFEAD\uFEB3\uFEEA',
      '\u0645\u062F\u0631\u0633\u0647'
    ),
    (
      'shaped word 10 of 25',
      '\uFE91\uFEAE\uFEE7\uFE8E\uFEE3\uFEEA',
      '\u0628\u0631\u0646\u0627\u0645\u0647'
    ),
    (
      'shaped word 11 of 25',
      '\uFEAF\uFE91\uFE8E\uFEE5',
      '\u0632\u0628\u0627\u0646'
    ),
    ('shaped word 12 of 25', '\uFB94\uFEDE', '\u06AF\u0644'),
    (
      'differs from Virastar: shaped word 13 of 25',
      '\uFE81\uFE8F',
      '\u0622\u0628'
    ),
    (
      'differs from Virastar: shaped word 14 of 25',
      '\uFE8D\uFBFE\uFEAE\uFE8D\uFEE5',
      '\u0627\u06CC\u0631\u0627\u0646'
    ),
    (
      'differs from Virastar: shaped word 15 of 25',
      '\uFEB7\uFBFF\uFEAE\uFE8D\uFEAF',
      '\u0634\u06CC\u0631\u0627\u0632'
    ),
    (
      'shaped word 16 of 25',
      '\uFEC3\uFEEE\uFEC3\uFBFD',
      '\u0637\u0648\u0637\u06CC'
    ),
    ('shaped word 17 of 25', '\uFECB\uFEB8\uFED6', '\u0639\u0634\u0642'),
    (
      'differs from Virastar: shaped word 18 of 25',
      '\uFECF\uFEAC\uFE8D',
      '\u063A\u0630\u0627'
    ),
    ('shaped word 19 of 25', '\uFED7\uFEE0\uFEE2', '\u0642\u0644\u0645'),
    ('shaped word 20 of 25', '\uFEBF\uFEAE\uFE8F', '\u0636\u0631\u0628'),
    (
      'shaped word 21 of 25',
      '\uFE9B\uFE8E\uFE91\uFE96',
      '\u062B\u0627\u0628\u062A'
    ),
    ('shaped word 22 of 25', '\uFEA3\uFEAE\uFED1', '\u062D\u0631\u0641'),
    ('shaped word 23 of 25', '\uFEE7\uFEEE\uFEE5', '\u0646\u0648\u0646'),
    ('shaped word 24 of 25', '\uFBFE\uFB8F', '\u06CC\u06A9'),
    (
      'shaped word 25 of 25',
      '\uFEEB\uFED4\uFE98\uFEEA',
      '\u200C\u0647\u0641\u062A\u0647'
    ),
  ];

  const others = <(String, String, String)>[
    ('Latin text is left alone', 'hello world', 'hello world'),
    ('the empty string', '', ''),
    (
      'ordinary Persian is left alone',
      '\u0633\u0644\u0627\u0645 \u062F\u0646\u06CC\u0627',
      '\u0633\u0644\u0627\u0645 \u062F\u0646\u06CC\u0627'
    ),
    (
      'a shaped word between ordinary words',
      '\u0627\u0648 \uFEB3\uFEE0\uFE8E\uFEE1 \u06AF\u0641\u062A',
      '\u0627\u0648 \u0633\u0644\u0627\u0645 \u06AF\u0641\u062A'
    ),
    (
      'digits and punctuation are left alone',
      '123 \u060C\u061F!',
      '123 \u060C\u061F!'
    ),
    ('a lam-alef ligature', '\uFEFC', '\u0644\u0627'),
    ('a visual ZWNJ with initial heh', '\uFEEB', '\u200C\u0647'),
    ('a final yeh form', '\uFEF2', '\u06CC\u200C'),
    ('the click letter \u01C3 becomes an exclamation mark', '\u01C3', '!'),
  ];

  group('FixPersianGlyphsRule', () {
    for (final (name, input, expected) in [...forms, ...words, ...others]) {
      test(name, () => expect(rule.apply(input), expected));
    }
  });
}
