import '../cleaning_rule.dart';

/// Removes the whitespace just inside brackets and quotes.
///
/// This is the second half of Virastar's `fix_spacing_for_braces_and_quotes`
/// option, which Virastar runs again after fixing punctuation spacing, because
/// that step can put spaces back. It works on `()`, `[]`, `{}`, `“”`
/// (U+201C, U+201D) and `«»` (U+00AB, U+00BB), and also removes a space before
/// the closing parenthesis of a Markdown link inside parentheses.
class FixBracesSpacingInsideRule extends CleaningRule {
  /// Creates the rule.
  const FixBracesSpacingInsideRule();

  static final List<RegExp> _pairs = [
    RegExp(r'(\()\s*([^)]+?)\s*?(\))'),
    RegExp(r'(\[)\s*([^\]]+?)\s*?(\])'),
    RegExp(r'(\{)\s*([^}]+?)\s*?(\})'),
    RegExp(r'(\u201C)\s*([^\u201D]+?)\s*?(\u201D)'),
    RegExp(r'(\u00AB)\s*([^\u00BB]+?)\s*?(\u00BB)'),
  ];
  static final RegExp _markdownLinkInParentheses = RegExp(
    r'(\(\[.*?\]\(.*?\))\s+(\))',
  );

  @override
  String apply(String input) {
    var text = input;
    for (final pair in _pairs) {
      text = text.replaceAllMapped(
        pair,
        (match) => '${match[1]}${match[2]}${match[3]}',
      );
    }
    return text.replaceAllMapped(
      _markdownLinkInParentheses,
      (match) => '${match[1]}${match[2]}',
    );
  }
}
