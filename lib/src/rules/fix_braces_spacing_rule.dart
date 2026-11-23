import '../cleaning_rule.dart';

/// Removes the spaces inside brackets and quotes and puts one space outside.
///
/// This is the first half of Virastar's `fix_spacing_for_braces_and_quotes`
/// option, which Virastar runs twice (see also `FixBracesSpacingInsideRule`).
/// It works on `()`, `[]`, `{}`, `“”` (U+201C, U+201D) and `«»`
/// (U+00AB, U+00BB). For each pair it removes the spaces, tabs and ZWNJs
/// around it and the whitespace inside it, then puts a single space on each
/// side.
///
/// Differences from Virastar: no space is added before a pair that starts a
/// line or the text, or after one that ends a line or the text. Virastar adds
/// them and relies on trimming later, which would leave a trailing space
/// before a line break.
///
/// Spaces that this rule adds before punctuation (for example in `(a) .`) are
/// meant to be removed by `FixPunctuationSpacingRule`, which comes after it in
/// Virastar's order.
class FixBracesSpacingRule extends CleaningRule {
  /// Creates the rule.
  const FixBracesSpacingRule();

  static final List<RegExp> _pairs = [
    RegExp(r'[ \t\u200C]*(\()\s*([^)]+?)\s*?(\))[ \t\u200C]*'),
    RegExp(r'[ \t\u200C]*(\[)\s*([^\]]+?)\s*?(\])[ \t\u200C]*'),
    RegExp(r'[ \t\u200C]*(\{)\s*([^}]+?)\s*?(\})[ \t\u200C]*'),
    RegExp(r'[ \t\u200C]*(\u201C)\s*([^\u201D]+?)\s*?(\u201D)[ \t\u200C]*'),
    RegExp(r'[ \t\u200C]*(\u00AB)\s*([^\u00BB]+?)\s*?(\u00BB)[ \t\u200C]*'),
  ];

  @override
  String apply(String input) {
    var text = input;
    for (final pair in _pairs) {
      text = _pad(text, pair);
    }
    return text;
  }

  static String _pad(String text, RegExp pair) {
    return text.replaceAllMapped(pair, (match) {
      final startsLine = match.start == 0 || text[match.start - 1] == '\n';
      final endsLine = match.end == text.length || text[match.end] == '\n';
      final before = startsLine ? '' : ' ';
      final after = endsLine ? '' : ' ';
      return '$before${match[1]}${match[2]}${match[3]}$after';
    });
  }
}
