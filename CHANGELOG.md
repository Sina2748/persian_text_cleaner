## 0.1.1

- README: link to the Flutter companion package,
  `persian_text_cleaner_flutter`.

## 0.1.0

First release.

- A port of all of Virastar's options as small `CleaningRule` classes:
  characters and digits, dashes, dots and ellipsis, quotes, punctuation and
  question marks, spacing, ZWNJ, hamzeh, prefixes and suffixes, diacritics and
  kashidas, dates, Markdown lists and links, HTML entities and shaped glyphs.
- `PersianCleaner`, which applies a list of rules in order, can protect regions
  of the text (`PreservedRegion`: URLs, code, HTML, front matter, entities and
  more) and can decode HTML entities.
- `PersianCleaner.standard`, a ready-made cleaner with every rule in Virastar's
  order.
- `FoldForSearchRule`, `PersianCleaner.search` and `persianSearchKey`, for
  comparing and searching Persian text regardless of spelling.
- Where this package differs from Virastar on purpose (fixes and design
  choices), see `doc/rules_checklist.md`.
