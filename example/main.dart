import 'package:persian_text_cleaner/persian_text_cleaner.dart';

void main() {
  // Rules run in the order given. This order follows Virastar's own order of
  // operations; leave a rule out if you do not want it. For example, leave out
  // FixEnglishQuotesRule when your text contains English apostrophes,
  // FixPunctuationSpacingRule when it contains URLs or file names, and the
  // prefix and suffix rules when separate words such as the month "mey" or the
  // word "tar" (wet) are likely.
  const cleaner = PersianCleaner([
    NormalizeLineEndingsRule(),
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
    FixBracesSpacingInsideRule(),
    FixMiscSpacingRule(),
    FixDiacriticsRule(),
    CollapseSpacesRule(),
    CleanupZwnjLateRule(),
    CollapseLineBreaksRule(),
    TrimTextRule(),
  ]);

  // Arabic kaf and yeh, a verb prefix and a plural written as separate words,
  // Arabic-Indic digits, an English comma, extra spaces, Windows line endings.
  print(
    cleaner.clean(
      '\u0643\u062A\u0627\u0628 \u0647\u0627 \u0631\u0627 '
      '\u0645\u06CC \u062E\u0648\u0627\u0646\u062F, \u0661\u0662\u0663 ...\r\n\r\n\r\n',
    ),
  );
}
