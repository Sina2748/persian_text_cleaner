import '../cleaning_rule.dart';

/// Replaces Arabic, Urdu, Pashto, Uyghur and Kurdish letter variants with
/// their standard Persian equivalents.
///
/// This is a port of Virastar's `fix_misc_non_persian_chars` option. The
/// replacements are:
///
/// | Found                      | Replaced with |
/// | -------------------------- | ------------- |
/// | U+0643 Arabic kaf          | U+06A9 kaf    |
/// | U+06AA swash kaf           | U+06A9 kaf    |
/// | U+064A Arabic yeh          | U+06CC yeh    |
/// | U+06D2 yeh barree          | U+06CC yeh    |
/// | U+0649 alef maksura        | U+06CC yeh    |
/// | U+06CD Pashto yeh          | U+06CC yeh    |
/// | U+06D0 Uyghur e            | U+06CC yeh    |
/// | U+06C1 heh goal            | U+0647 heh    |
/// | U+06D5 Kurdish ae          | U+0647 heh    |
///
/// U+06BE (heh doachashmee) is deliberately left alone, because Virastar's
/// code leaves it alone even though its README mentions the Kurdish he.
class FixArabicLettersRule extends CleaningRule {
  /// Creates the rule.
  const FixArabicLettersRule();

  static const Map<int, int> _replacements = {
    0x0643: 0x06A9,
    0x06AA: 0x06A9,
    0x064A: 0x06CC,
    0x06D2: 0x06CC,
    0x0649: 0x06CC,
    0x06CD: 0x06CC,
    0x06D0: 0x06CC,
    0x06C1: 0x0647,
    0x06D5: 0x0647,
  };

  @override
  String apply(String input) {
    final buffer = StringBuffer();
    for (final rune in input.runes) {
      buffer.writeCharCode(_replacements[rune] ?? rune);
    }
    return buffer.toString();
  }
}
