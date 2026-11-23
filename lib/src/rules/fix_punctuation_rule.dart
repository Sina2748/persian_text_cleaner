import '../cleaning_rule.dart';
import '../word_guard.dart';

/// Replaces the English comma and semicolon with the Persian ones.
///
/// This is a port of Virastar's `fix_punctuations` option: `,` becomes `،`
/// (U+060C) and `;` becomes `؛` (U+061B). It works word by word and leaves
/// words that look like English, format strings or HTML entities alone (see
/// `FixDigitsRule` for the exact guards).
///
/// Run `FixNumeralSymbolsRule` first, so that the comma in `۱,۰۰۰` becomes a
/// thousands separator and not a Persian comma.
class FixPunctuationRule extends CleaningRule {
  /// Creates the rule.
  const FixPunctuationRule();

  @override
  String apply(String input) => mapUnprotectedWords(
        input,
        (word) => word.replaceAll(',', '\u060C').replaceAll(';', '\u061B'),
      );
}
