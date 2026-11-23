import 'package:persian_text_cleaner/persian_text_cleaner.dart';

void main() {
  // Rules run in the order given. This order follows Virastar's own order of
  // operations; leave a rule out if you do not want it (for example
  // FixEnglishQuotesRule when your text contains English apostrophes, or
  // FixPunctuationSpacingRule when it contains URLs or file names).
  const cleaner = PersianCleaner([
    NormalizeLineEndingsRule(),
    FixArabicLettersRule(),
    FixDashesRule(),
    FixThreeDotsRule(),
    NormalizeEllipsisRule(),
    RemoveSpacesBeforeEllipsisRule(),
    FixEnglishQuotesPairsRule(),
    FixEnglishQuotesRule(),
    FixDigitsRule(),
    FixNumeralSymbolsRule(),
    FixPunctuationRule(),
    FixQuestionMarkRule(),
    NormalizeDatesRule(),
    FixBracesSpacingRule(),
    CleanupExtraMarksRule(),
    FixPunctuationSpacingRule(),
    KashidasAsParentheticRule(),
    CleanupKashidasRule(),
    FixBracesSpacingInsideRule(),
    FixMiscSpacingRule(),
    FixDiacriticsRule(),
    CollapseSpacesRule(),
    CollapseLineBreaksRule(),
    TrimTextRule(),
  ]);

  // Arabic kaf and yeh, Arabic-Indic and English digits, an English comma,
  // spaces inside parentheses, extra spaces, an ellipsis, Windows line endings.
  print(
    cleaner.clean(
      '\u0643\u062A\u0627\u0628  (  \u0661\u0662\u0663 ) , 456??...\r\n\r\n\r\n',
    ),
  );
}
