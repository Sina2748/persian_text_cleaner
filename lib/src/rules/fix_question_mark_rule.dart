import '../cleaning_rule.dart';
import '../word_guard.dart';

/// Replaces the English question mark `?` with the Persian one `؟` (U+061F).
///
/// This is a port of Virastar's `fix_question_mark` option. It works word by
/// word and leaves words that look like English, format strings or HTML
/// entities alone (see `FixDigitsRule` for the exact guards), so a question
/// mark inside a URL is not changed.
class FixQuestionMarkRule extends CleaningRule {
  /// Creates the rule.
  const FixQuestionMarkRule();

  @override
  String apply(String input) =>
      mapUnprotectedWords(input, (word) => word.replaceAll('?', '\u061F'));
}
