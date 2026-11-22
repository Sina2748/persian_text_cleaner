import '../cleaning_rule.dart';

/// Replaces Arabic-Indic and English digits with Persian digits.
///
/// This is a port of Virastar's `fix_arabic_numbers` and
/// `fix_english_numbers` options.
///
/// Arabic-Indic digits (U+0660 to U+0669) are always converted. English digits
/// (0 to 9) are converted word by word, and a word is left untouched when it:
///
/// * contains a run of two or more Latin letters, hyphens or underscores
///   (so `abc123`, `COVID-19` and `x-1` stay as they are, while `a1` and
///   `H2O` do not match and are converted),
/// * contains a printf-style directive such as `%5d` or `%1$s`, or
/// * contains a numeric HTML entity such as `&#123;`.
class FixDigitsRule extends CleaningRule {
  /// Creates the rule.
  ///
  /// Set [arabic] or [english] to `false` to skip that kind of digit.
  const FixDigitsRule({this.arabic = true, this.english = true});

  /// Whether Arabic-Indic digits are converted.
  final bool arabic;

  /// Whether English digits are converted.
  final bool english;

  static const int _persianZero = 0x06F0;
  static const int _arabicIndicZero = 0x0660;
  static const int _englishZero = 0x0030;

  static final RegExp _word = RegExp(r'\S+');
  static final RegExp _latinRun = RegExp(r'[a-zA-Z\-_]{2,}');
  static final RegExp _printfDirective = RegExp(
    r"%(?:\d+\$)?[+-]?(?:[ 0]|'.{1})?-?\d*(?:\.\d+)?[bcdeEufFgGosxX]",
  );
  static final RegExp _numericEntity = RegExp(r'&#\d+;');

  @override
  String apply(String input) {
    var text = input;
    if (arabic) {
      text = _convert(text, _arabicIndicZero);
    }
    if (english) {
      text = text.replaceAllMapped(_word, (match) {
        final word = match[0]!;
        return _shouldSkip(word) ? word : _convert(word, _englishZero);
      });
    }
    return text;
  }

  static bool _shouldSkip(String word) =>
      _latinRun.hasMatch(word) ||
      _printfDirective.hasMatch(word) ||
      _numericEntity.hasMatch(word);

  /// Converts the ten digits starting at [zero] to Persian digits.
  static String _convert(String text, int zero) {
    final buffer = StringBuffer();
    for (final rune in text.runes) {
      if (rune >= zero && rune <= zero + 9) {
        buffer.writeCharCode(_persianZero + (rune - zero));
      } else {
        buffer.writeCharCode(rune);
      }
    }
    return buffer.toString();
  }
}
