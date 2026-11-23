import 'package:persian_text_cleaner/persian_text_cleaner.dart';

void main() {
  // Rules run in the order given. This order follows Virastar's.
  const cleaner = PersianCleaner([
    NormalizeLineEndingsRule(),
    FixArabicLettersRule(),
    FixDigitsRule(),
    FixDiacriticsRule(),
    CollapseSpacesRule(),
    CollapseLineBreaksRule(),
    TrimTextRule(),
  ]);

  // Arabic kaf and yeh, Arabic-Indic and English digits, extra spaces and
  // blank lines, Windows line endings.
  print(
    cleaner.clean(
      '\u0643\u062A\u0627\u0628\r\n \r\n\r\n   '
      '\u0661\u0662\u0663   456  ',
    ),
  );
}
