import '../cleaning_rule.dart';

/// Replaces runs of two or more spaces with a single space.
///
/// This ports the first part of Virastar's `cleanup_spacing` option. A run of
/// spaces right before a line break is kept as it is, because two trailing
/// spaces mean a hard line break in Markdown.
///
/// Only the space character (U+0020) is collapsed; tabs and other kinds of
/// whitespace are left alone.
///
/// Differences from Virastar: a run of spaces at the very end of the text is
/// collapsed to one space (Virastar removes it), and a run before a line break
/// is kept whole (Virastar shortens it). A later trimming rule is expected to
/// handle the start and end of the text.
class CollapseSpacesRule extends CleaningRule {
  /// Creates the rule.
  const CollapseSpacesRule();

  // The lookahead refuses to end the match before another space or a newline,
  // so a run is either collapsed completely or left completely alone.
  static final RegExp _spaceRun = RegExp(r' {2,}(?![\n ])');

  @override
  String apply(String input) => input.replaceAll(_spaceRun, ' ');
}
