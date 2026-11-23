import '../cleaning_rule.dart';

/// Replaces three or more dots with a single ellipsis character (U+2026).
///
/// This is a port of Virastar's `fix_three_dots` option. Spaces between dots
/// are removed first, so `. . .` also becomes an ellipsis. Two dots are left
/// alone.
class FixThreeDotsRule extends CleaningRule {
  /// Creates the rule.
  const FixThreeDotsRule();

  static final RegExp _spacedDots = RegExp(r'\. +(?=\.)');
  static final RegExp _dotRun = RegExp(r'\.{3,}');

  @override
  String apply(String input) =>
      input.replaceAll(_spacedDots, '.').replaceAll(_dotRun, '\u2026');
}
