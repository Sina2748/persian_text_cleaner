import 'package:persian_text_cleaner/persian_text_cleaner.dart';

void main() {
  // Rules run in the order given. This order follows Virastar's.
  const cleaner = PersianCleaner([
    FixArabicLettersRule(),
    FixDigitsRule(),
    CollapseSpacesRule(),
  ]);

  // Arabic kaf and yeh, Arabic-Indic and English digits, extra spaces.
  print(cleaner.clean('\u0643\u062A\u0627\u0628  \u0661\u0662\u0663   456'));
}
