import 'package:persian_text_cleaner/persian_text_cleaner.dart';

void main() {
  // 1. The ready-made cleaner: every rule in Virastar's order, URLs and code
  //    protected, entities decoded.
  print(
    PersianCleaner.standard.clean(
      '\u0643\u062A\u0627\u0628  \u0661\u0662\u0663, '
      'https://example.com/a?b=1,2 `x,1`\r\n\r\n\r\n',
    ),
  );

  // 2. Search: texts that differ only in spelling give the same key.
  final title = persianSearchKey('\u06A9\u062A\u0627\u0628\u200C\u0647\u0627');
  final query = persianSearchKey('\u0643\u062A\u0627\u0628\u0647\u0627');
  print(title.contains(query)); // true

  // 3. Your own cleaner. Rules run in the order given; this is the order the
  //    standard cleaner uses, which follows Virastar's own order of operations.
  //    Leave a rule out if you do not want it: for example
  //    FixEnglishQuotesRule when your text contains English apostrophes, and
  //    the prefix and suffix rules when separate words such as the month "mey"
  //    or the word "tar" (wet) are likely.
  const custom = PersianCleaner(
    [
      NormalizeLineEndingsRule(),
      FixPersianGlyphsRule(),
      FixArabicLettersRule(),
      FixDashesRule(),
      FixThreeDotsRule(),
      NormalizeEllipsisRule(),
      RemoveSpacesBeforeEllipsisRule(),
      FixEnglishQuotesPairsRule(),
      FixEnglishQuotesRule(),
      FixHamzehRule(),
      CleanupRlmRule(),
      CleanupZwnjRule(),
      FixDigitsRule(),
      FixNumeralSymbolsRule(),
      FixPunctuationRule(),
      FixQuestionMarkRule(),
      NormalizeDatesRule(),
      FixPrefixSpacingRule(),
      FixSuffixSpacingRule(),
      FixSuffixMiscRule(),
      FixBracesSpacingRule(),
      CleanupExtraMarksRule(),
      FixPunctuationSpacingRule(),
      KashidasAsParentheticRule(),
      CleanupKashidasRule(),
      NormalizeMarkdownBracesRule(),
      NormalizeMarkdownListsRule(),
      FixBracesSpacingInsideRule(),
      FixMiscSpacingRule(),
      FixDiacriticsRule(),
      CollapseSpacesRule(),
      CleanupZwnjLateRule(),
      CollapseLineBreaksRule(),
      TrimTextRule(),
    ],
    // URLs, code, HTML and similar stay exactly as written.
    preserve: PreservedRegion.defaults,
    // Decode &quot; and numeric entities, keep &nbsp; and unknown ones.
    decodeHtmlEntities: true,
  );
  print(custom.clean('\u0645\u06CC \u0631\u0648\u0645 ...'));
}
