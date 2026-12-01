# persian_text_cleaner_flutter

Flutter helpers for Persian text input, built on
[`persian_text_cleaner`](../persian_text_cleaner).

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

## Setup

This package expects `persian_text_cleaner` in a sibling folder (see the path
dependency in `pubspec.yaml`). Copy `LICENSE` from that package, then:

```bash
flutter pub get
flutter test
flutter analyze
```
