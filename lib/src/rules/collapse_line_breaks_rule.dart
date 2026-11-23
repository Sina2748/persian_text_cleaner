import '../cleaning_rule.dart';

/// Turns any stretch of line breaks and whitespace between two line breaks
/// into exactly one blank line (`\n\n`).
///
/// This is a port of Virastar's `cleanup_line_breaks` option. It removes
/// whitespace-only lines, and reduces three or more line breaks in a row to
/// two. A single line break is left alone.
///
/// Run `NormalizeLineEndingsRule` first. Otherwise a Windows line ending
/// leaves a stray `\r` in front of the blank line.
class CollapseLineBreaksRule extends CleaningRule {
  /// Creates the rule.
  const CollapseLineBreaksRule();

  // Whitespace (which includes `\n`) or a ZWNJ between two line breaks.
  static final RegExp _blankStretch = RegExp(r'\n[\s\u200C]*\n');

  @override
  String apply(String input) => input.replaceAll(_blankStretch, '\n\n');
}
