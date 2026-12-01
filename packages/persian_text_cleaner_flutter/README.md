# persian_text_cleaner_flutter

Flutter helpers for Persian text input, built on
[`persian_text_cleaner`](https://pub.dev/packages/persian_text_cleaner). For the full set of cleaning rules
and search helpers in pure Dart, see that package.

## Install

```bash
flutter pub add persian_text_cleaner_flutter
```

## `PersianTextInputFormatter`

A `TextInputFormatter` that fixes Persian text as the user types it:

- Arabic kaf (ك) and yeh (ي), which many keyboards produce and which look almost
  like the Persian letters, become ک and ی.
- English and Arabic-Indic digits become Persian digits.

```dart
TextField(
  inputFormatters: const [PersianTextInputFormatter()],
)
```

Both switches can be turned off:

```dart
const PersianTextInputFormatter(persianDigits: false)
```

Every change replaces one character by one character, so the cursor, the
selection and the composing region are not disturbed. For changes that add or
remove characters (spacing, ZWNJs, punctuation), clean the finished text with
`PersianCleaner.standard` from `persian_text_cleaner` instead.

## Licence

MIT, see `LICENSE`.
