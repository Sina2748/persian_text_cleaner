# persian_text_cleaner_flutter

Flutter helpers for Persian (Farsi) text input, built on
[`persian_text_cleaner`](https://pub.dev/packages/persian_text_cleaner). It
gives you `PersianTextInputFormatter`, which fixes Arabic letters and digits in a
`TextField` while the user types, so the text you store is consistent from the
start. For the full set of cleaning rules and search helpers in pure Dart, see
that package.

<p dir="rtl">این پکیج کمک می‌کند متن فارسی از همان لحظهٔ تایپ درست وارد برنامه‌تان شود. وقتی کاربر در یک کادر متنی می‌نویسد، «ك» و «ي» عربی را به «ک» و «ی» فارسی تبدیل می‌کند و رقم‌های انگلیسی و عربی را به رقم فارسی تغییر می‌دهد. به این ترتیب متنی که ذخیره می‌کنید یکدست است و جست‌وجو در آن درست کار می‌کند. برای تمیز کردن کامل متن و جست‌وجو، از پکیج اصلی <a href="https://pub.dev/packages/persian_text_cleaner">persian_text_cleaner</a> استفاده کنید.</p>

## Why

Many keyboards, especially Arabic ones and some phone keyboards, type Arabic kaf
and yeh (`ك` and `ي`, U+0643 and U+064A) instead of the Persian letters (`ک` and
`ی`, U+06A9 and U+06CC). They look almost the same on screen, but they are
different characters. If a user types `كتاب` and your data says `کتاب`, a search
or a comparison finds nothing, and the same word ends up stored in two
spellings. Digits have the same problem: `123`, `١٢٣` and `۱۲۳` all look like
numbers, but they are three different strings.

Fixing the text as it is typed means it never reaches your database in the wrong
form.

## Install

```bash
flutter pub add persian_text_cleaner_flutter
```

## Usage

```dart
import 'package:persian_text_cleaner_flutter/persian_text_cleaner_flutter.dart';

TextField(
  textDirection: TextDirection.rtl,
  inputFormatters: const [PersianTextInputFormatter()],
)
```

It works the same with `TextFormField`, and on pasted text as well as typed
text.

## What it changes

| Typed | Becomes |
| --- | --- |
| `ك` (Arabic kaf), `ڪ` | `ک` |
| `ي` (Arabic yeh), `ى`, `ے`, `ۍ`, `ې` | `ی` |
| `ہ`, `ە` | `ه` |
| `0123456789` | `۰۱۲۳۴۵۶۷۸۹` |
| `٠١٢٣٤٥٦٧٨٩` (Arabic-Indic) | `۰۱۲۳۴۵۶۷۸۹` |

## Options

Both conversions are on by default, and each can be turned off:

```dart
// Fix letters only, keep the digits the user types.
const PersianTextInputFormatter(persianDigits: false)

// Convert digits only.
const PersianTextInputFormatter(fixArabicLetters: false)
```

To apply the same conversions outside a text field, for example to text that
was saved before you added the formatter, call `convert`:

```dart
const formatter = PersianTextInputFormatter();
print(formatter.convert('كتاب 12')); // کتاب ۱۲
```

## Why it does not do more

Every change replaces one character with one character, so the text keeps its
length. That is what keeps the cursor, the selection and the keyboard's
composing region where they are while the user types. Fixes that add or remove
characters, such as spacing, half-spaces (ZWNJ) and punctuation, would make the
cursor jump, so the formatter leaves them out.

Run those on the finished text instead, for example when the form is submitted:

```dart
import 'package:persian_text_cleaner/persian_text_cleaner.dart';

final cleaned = PersianCleaner.standard.clean(controller.text);
```

For searching, compare `persianSearchKey` values from `persian_text_cleaner`
rather than the raw text.

## Things to know

- **Digits are converted everywhere.** The formatter only sees the text typed so
  far, so it cannot tell a Persian sentence from an email address, a URL or a
  code. Use `persianDigits: false` on fields like those.
- **Persian digits are not numbers to Dart.** `int.parse('۱۲')` throws. If a
  field holds a number you need to parse, turn `persianDigits` off or convert the
  digits back before parsing.
- **It does not change direction.** Set `textDirection: TextDirection.rtl` on
  the field yourself if it is mainly for Persian text.

## Example

`example/lib/main.dart` is a small app with a text field and a switch for each
option.

## Licence

MIT, see `LICENSE`.
