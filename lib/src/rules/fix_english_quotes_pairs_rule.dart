import '../cleaning_rule.dart';

/// Replaces pairs of curly English double quotes with Persian guillemets.
///
/// This is a port of Virastar's `fix_english_quotes_pairs` option: text
/// between U+201C and U+201D on one line is wrapped in U+00AB and U+00BB.
class FixEnglishQuotesPairsRule extends CleaningRule {
  /// Creates the rule.
  const FixEnglishQuotesPairsRule();

  static final RegExp _pair = RegExp(r'\u201C(.+?)\u201D');

  @override
  String apply(String input) =>
      input.replaceAllMapped(_pair, (match) => '\u00AB${match[1]}\u00BB');
}
