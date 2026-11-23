import '../cleaning_rule.dart';

/// Tidies the ellipsis character (U+2026) and the spaces around it.
///
/// This is a port of Virastar's `normalize_ellipsis` option. It:
///
/// * replaces several ellipses in a row with one,
/// * replaces several spaces before an ellipsis with one space, and
/// * replaces any spaces, tabs and ZWNJs after an ellipsis with one space.
///
/// Differences from Virastar: Virastar applies the last two steps only to the
/// first ellipsis in the text (a missing regular-expression flag), whereas this
/// rule applies them to every ellipsis. And no space is left after an ellipsis
/// that ends the text or a line, where Virastar would leave one before a line
/// break.
class NormalizeEllipsisRule extends CleaningRule {
  /// Creates the rule.
  const NormalizeEllipsisRule();

  static final RegExp _repeated = RegExp(r'\u2026{2,}');
  static final RegExp _spacesBefore = RegExp(r' {2,}\u2026');
  static final RegExp _spacesAfter = RegExp(r'\u2026[ \t\u200C]*');

  @override
  String apply(String input) {
    final text = input
        .replaceAll(_repeated, '\u2026')
        .replaceAll(_spacesBefore, ' \u2026');
    return text.replaceAllMapped(_spacesAfter, (match) {
      final end = match.end;
      final endsLine = end == text.length || text[end] == '\n';
      return endsLine ? '\u2026' : '\u2026 ';
    });
  }
}
