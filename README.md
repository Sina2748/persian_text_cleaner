# persian_text_cleaner

[![CI](https://github.com/Sina2748/persian_text_cleaner/actions/workflows/ci.yml/badge.svg)](https://github.com/Sina2748/persian_text_cleaner/actions/workflows/ci.yml)

Cleans and normalises Persian (Farsi) text in pure Dart: fixes Arabic letters,
digits, spacing, punctuation, ZWNJ (half-space), shaped glyphs copied from PDFs,
and more, without touching URLs, code or HTML. It also gives you a key for
comparing and searching Persian text regardless of how it was spelled.
For Flutter text fields, see the companion package
[`persian_text_cleaner_flutter`](https://pub.dev/packages/persian_text_cleaner_flutter).

It is a Dart port of [Virastar](https://github.com/brothersincode/virastar),
split into small rules that you can use together or one by one, plus the search
helpers. It has no dependencies and works in Flutter apps, servers and
command-line tools.

## Install

```bash
dart pub add persian_text_cleaner
```

## Clean text for reading

```dart
import 'package:persian_text_cleaner/persian_text_cleaner.dart';

void main() {
  print(PersianCleaner.standard.clean(
    'او می رود و کتاب ها را می خواند , و خانه ی من بزرگ تر است.',
  ));
  // او می‌رود و کتاب‌ها را می‌خواند، و خانهٔ من بزرگ‌تر است.
}
```

`PersianCleaner.standard` applies every rule in the order Virastar does, and
protects URLs, code, HTML and similar regions. More examples (each of these is
checked by a test):

| Input | Output |
| --- | --- |
| ``از دستور `npm install` استفاده کنید , سپس `npm start` را بزنید.`` | ``از دستور `npm install` استفاده کنید، سپس `npm start` را بزنید.`` |
| `قیمت 1,000&nbsp;تومان و &quot;نقل قول&quot; و &amp; علامت` | `قیمت ۱٬۰۰۰&nbsp;تومان و «نقل قول» و &amp; علامت` |
| ``ساعت 12:30 و تاریخ 05-01-2024 و `code,1.5` و http://a.b/c.d, تمام`` | ``ساعت ۱۲:۳۰ و تاریخ ۲۰۲۴/۰۱/۰۵ و `code,1.5` و http://a.b/c.d, تمام`` |

The code, the URL and the entities stay as written; the text around them is
cleaned.

Some of what it fixes cannot be seen on screen. Arabic kaf and yeh (`ك` and
`ي`, U+0643 and U+064A) look almost the same as the Persian letters (`ک` and
`ی`, U+06A9 and U+06CC), but they are different characters, so a search for one
does not find the other. Text copied from PDFs can also contain the shaped
presentation forms of letters (U+FB50 to U+FDFF and U+FE70 to U+FEFF), which
become ordinary letters again.

## Compare and search

```dart
final title = persianSearchKey('کتاب‌ها');    // with a ZWNJ
final query = persianSearchKey('كتابها');      // Arabic kaf, no ZWNJ
print(title.contains(query));                   // true
```

`persianSearchKey` gives the same key to texts that differ only in:

- Arabic or Persian kaf and yeh, and shaped presentation forms,
- diacritics, kashidas, ZWNJ and direction marks,
- `آ` and `ا`, teh marbuta and heh, and a hamza above a heh,
- Persian, Arabic-Indic and English digits,
- letter case.

Compute the key of the query and of the text, and check whether one contains the
other. With `ignoreSpaces: true`, `کتاب ها`, `کتاب‌ها` and `کتابها` also match,
at the price of a query being able to match across word boundaries.

The key is only for comparing; it is not a nicer spelling of the text. It does
not split words, stem them, or treat the spoken and written forms of a word
(`میخوام` and `می‌خواهم`) as the same.

## Choose your own rules

Everything `PersianCleaner.standard` does is a small `CleaningRule` class, and a
cleaner is just a list of them, applied in order:

```dart
const cleaner = PersianCleaner(
  [
    FixArabicLettersRule(),
    FixDigitsRule(),
    FixPunctuationRule(),
    CollapseSpacesRule(),
    TrimTextRule(),
  ],
  preserve: PreservedRegion.defaults, // URLs, code, HTML, front matter, entities
  decodeHtmlEntities: true,
);
```

`example/main.dart` has the full list in the standard order. The order matters
(for example, digits are converted before the percent sign and the decimal
point next to them are), so start from that list and remove what you do not
want. `PersianCleaner.search` is the cleaner behind `persianSearchKey`.

## Things to know

Some rules guess, as Virastar does, and can be wrong for some text. If yours
contains any of these, leave the rule out:

- **Prefixes and suffixes.** `می رود` becomes `می‌رود` and `کتاب ها` becomes
  `کتاب‌ها`, but a separate word spelled like a prefix or suffix is joined too,
  for example the month in `ماه می ۲۰۲۰`. (`FixPrefixSpacingRule`,
  `FixSuffixSpacingRule`.)
- **Spacing around punctuation.** It adds a space after every dot, so a file name
  such as `file.txt`, an English abbreviation, a format string like `%.2f`, or an
  email address (`me@example.com` becomes `me@example. com`) is split. URLs with
  a scheme (`https://…`) are protected, bare domains and emails are not.
  (`FixPunctuationSpacingRule`.)
- **English quotes.** Two apostrophes on a line are taken for a quote, so
  `it's a dog's life` is changed. (`FixEnglishQuotesRule`.)

Cleaning is meant to be done once. A few inputs need a second pass to settle
(for example `کتاب  ها` with two spaces); they are listed in
`doc/rules_checklist.md`, together with every place where this package differs
from Virastar on purpose.

## Flutter

For a text field that fixes Arabic letters and digits as the user types, see the
companion package `persian_text_cleaner_flutter`.

## Credits and licence

Released under the MIT licence (see `LICENSE`). The rules and their expected
behaviour come from [Virastar](https://github.com/brothersincode/virastar) by
Brothers in Code, which is a port of the Ruby gem by Allen A. Bargi; the licence
notices are in `THIRD_PARTY_NOTICES.md`.
