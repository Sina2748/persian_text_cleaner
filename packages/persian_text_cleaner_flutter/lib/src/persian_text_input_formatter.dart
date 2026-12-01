import 'package:flutter/services.dart';
import 'package:persian_text_cleaner/persian_text_cleaner.dart';

/// Fixes Persian text as the user types it.
///
/// Many Arabic keyboards type Arabic kaf (ك) and yeh (ي), which look almost the
/// same as the Persian letters (ک and ی) but are different characters. This
/// formatter changes them to the Persian letters, and can also change English
/// and Arabic-Indic digits to Persian digits:
///
/// ```dart
/// TextField(
///   inputFormatters: const [PersianTextInputFormatter()],
/// )
/// ```
///
/// Every change replaces one character by one character, so the text keeps its
/// length and the cursor, the selection and the composing region stay where
/// they are. For this reason the formatter does not apply the rules of
/// `PersianCleaner` that insert or remove characters (spacing, ZWNJs and so
/// on); run those on the finished text instead, for example with
/// `PersianCleaner.standard`.
class PersianTextInputFormatter extends TextInputFormatter {
  /// Creates a formatter.
  ///
  /// With [fixArabicLetters], Arabic and other variants of kaf, yeh and heh
  /// become the Persian letters (see `FixArabicLettersRule`). With
  /// [persianDigits], English and Arabic-Indic digits become Persian digits.
  const PersianTextInputFormatter({
    this.fixArabicLetters = true,
    this.persianDigits = true,
  });

  /// Whether Arabic variants of kaf, yeh and heh are replaced.
  final bool fixArabicLetters;

  /// Whether English and Arabic-Indic digits are replaced by Persian digits.
  ///
  /// Unlike `FixDigitsRule`, this converts every digit, including those inside
  /// English words, because the formatter sees only the text typed so far and
  /// cannot tell what a word will turn out to be.
  final bool persianDigits;

  static const FixArabicLettersRule _lettersRule = FixArabicLettersRule();

  /// Applies the conversions of this formatter to [text].
  ///
  /// The result always has the same length as [text].
  String convert(String text) {
    var result = text;
    if (fixArabicLetters) {
      result = _lettersRule.apply(result);
    }
    if (persianDigits) {
      result = _toPersianDigits(result);
    }
    return result;
  }

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = convert(newValue.text);
    if (text == newValue.text) {
      return newValue;
    }
    return newValue.copyWith(text: text);
  }

  static String _toPersianDigits(String text) {
    final buffer = StringBuffer();
    for (final rune in text.runes) {
      if (rune >= 0x30 && rune <= 0x39) {
        buffer.writeCharCode(0x06F0 + (rune - 0x30));
      } else if (rune >= 0x0660 && rune <= 0x0669) {
        buffer.writeCharCode(0x06F0 + (rune - 0x0660));
      } else {
        buffer.writeCharCode(rune);
      }
    }
    return buffer.toString();
  }
}
