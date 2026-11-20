# persian_text_cleaner

Cleans and normalises Persian (Farsi) text in pure Dart: fixes Arabic letters,
digits, spacing, punctuation and ZWNJ (half-space). Inspired by
[Virastar](https://github.com/brothersincode/virastar).

> **Status: pre-release.** Only the rule pipeline exists so far. The cleaning
> rules are being added in small, tested steps.

## Goal

```dart
// Planned API (not implemented yet)
final cleaner = PersianCleaner(/* rules */);
cleaner.clean('فارسي را كمی درست تر می نويسيم');
// => 'فارسی را کمی درست‌تر می‌نویسیم'
```

## Design

- Pure Dart: works in Flutter apps, servers and command-line tools.
- One small, individually tested rule per file.
- Rules run in a fixed, documented order.

## Credits and licence

Released under the MIT licence (see `LICENSE`). Rules and behaviour are
informed by Virastar and its predecessors; see `THIRD_PARTY_NOTICES.md`.
