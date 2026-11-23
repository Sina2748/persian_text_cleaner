import '../cleaning_rule.dart';

/// Replaces straight quote marks (`"`, `'` and `` ` ``) with Persian
/// guillemets.
///
/// This is a port of Virastar's `fix_english_quotes` option. Text between two
/// matching runs of quote marks on one line is wrapped in U+00AB and U+00BB.
///
/// Be careful with text that contains English apostrophes: two apostrophes on
/// one line are treated as a pair, so `it's a dog's life` is changed. Leave
/// this rule out of the cleaner if your text mixes in English prose.
class FixEnglishQuotesRule extends CleaningRule {
  /// Creates the rule.
  const FixEnglishQuotesRule();

  static final RegExp _pair = RegExp(r'''(["'`]+)(.+?)(\1)''');

  @override
  String apply(String input) =>
      input.replaceAllMapped(_pair, (match) => '\u00AB${match[2]}\u00BB');
}
