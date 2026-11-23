import '../cleaning_rule.dart';
import '../word_guard.dart';

/// Replaces the percent sign, decimal point and thousands comma next to
/// Persian digits with the Persian symbols.
///
/// This is a port of Virastar's `fix_numeral_symbols` option:
///
/// * `%` right after a Persian digit becomes `٪` (U+066A),
/// * `.` between Persian digits becomes `٫` (U+066B), and
/// * `,` between Persian digits becomes `٬` (U+066C).
///
/// Only Persian digits trigger it, so run `FixDigitsRule` first. It works word
/// by word and leaves words that look like English, format strings or HTML
/// entities alone (see `FixDigitsRule` for the exact guards). Because words
/// contain no spaces, a space between the digit and `%` is not handled, which
/// is also how Virastar behaves.
class FixNumeralSymbolsRule extends CleaningRule {
  /// Creates the rule.
  const FixNumeralSymbolsRule();

  static final RegExp _percent = RegExp(r'([\u06F0-\u06F9])%');
  static final RegExp _decimalPoint =
      RegExp(r'([\u06F0-\u06F9])\.(?=[\u06F0-\u06F9])');
  static final RegExp _thousandsComma =
      RegExp(r'([\u06F0-\u06F9]),(?=[\u06F0-\u06F9])');

  @override
  String apply(String input) => mapUnprotectedWords(
        input,
        (word) => word
            .replaceAllMapped(_percent, (match) => '${match[1]}\u066A')
            .replaceAllMapped(_decimalPoint, (match) => '${match[1]}\u066B')
            .replaceAllMapped(_thousandsComma, (match) => '${match[1]}\u066C'),
      );
}
