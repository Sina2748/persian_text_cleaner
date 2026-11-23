import '../cleaning_rule.dart';

/// Replaces kashidas used like a dash between spaces with an en dash (U+2013).
///
/// This is a port of Virastar's `kashidas_as_parenthetic` option. A run of
/// kashidas (tatweel, U+0640) that starts after whitespace, or ends before
/// whitespace, is replaced by one en dash. The start and the end of the text
/// count as whitespace here, as they do in Virastar.
class KashidasAsParentheticRule extends CleaningRule {
  /// Creates the rule.
  const KashidasAsParentheticRule();

  static final RegExp _afterWhitespace = RegExp(r'(^|\s)\u0640+');
  static final RegExp _beforeWhitespace = RegExp(r'\u0640+(\s|$)');

  @override
  String apply(String input) => input
      .replaceAllMapped(_afterWhitespace, (match) => '${match[1]}\u2013')
      .replaceAllMapped(_beforeWhitespace, (match) => '\u2013${match[1]}');
}
