import '../cleaning_rule.dart';

/// Rewrites the ending heh, ZWNJ and yeh-yeh as heh, ZWNJ and ای.
///
/// This is a port of Virastar's `fix_suffix_misc` option. A word that ends in
/// heh, a ZWNJ (or left-to-right mark), then ئی or یی, and is followed by
/// whitespace, a ZWNJ, a direction mark or the end of the text, gets the ending
/// heh, ZWNJ, alef and yeh, so that `خانه‌یی` becomes `خانه‌ای`.
class FixSuffixMiscRule extends CleaningRule {
  /// Creates the rule.
  const FixSuffixMiscRule();

  static final RegExp _ending = RegExp(
    r'(\S)\u0647[\u200C\u200E][\u0626\u06CC]\u06CC([\s\u200C\u200E]|$)',
  );

  @override
  String apply(String input) => input.replaceAllMapped(
        _ending,
        (match) => '${match[1]}\u0647\u200C\u0627\u06CC${match[2]}',
      );
}
