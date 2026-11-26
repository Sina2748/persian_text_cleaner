import 'package:persian_text_cleaner/persian_text_cleaner.dart';

void main() {
  // Rules run in the order given. This order follows Virastar's own order of
  // operations; leave a rule out if you do not want it. For example, leave out
  // FixEnglishQuotesRule when your text contains English apostrophes, and the
  // prefix and suffix rules when separate words such as the month "mey" or the
  // word "tar" (wet) are likely.
  const cleaner = PersianCleaner(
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

  // Arabic kaf and yeh, Arabic-Indic digits, a comma next to a URL, inline
  // code, extra spaces and Windows line endings.
  print(
    cleaner.clean(
      '\u0643\u062A\u0627\u0628  \u0661\u0662\u0663, '
      'https://example.com/a?b=1,2 `x,1`\r\n\r\n\r\n',
    ),
  );
}
