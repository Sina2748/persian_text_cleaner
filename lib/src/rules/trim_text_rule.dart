import '../characters.dart';
import '../cleaning_rule.dart';

/// Trims the text, and removes the indentation at the start of each line.
///
/// This is a port of Virastar's `cleanup_begin_and_end` option:
///
/// * after one or more line breaks, spaces, tabs, ZWNJs and no-break spaces
///   are removed, and
/// * whitespace, ZWNJs and the left-to-right and right-to-left marks are
///   removed from the start and the end of the whole text.
///
/// Because it removes the indentation of every line, do not use it on text
/// where leading spaces matter, such as indented code or nested Markdown
/// lists. Spaces at the end of a line are not touched.
class TrimTextRule extends CleaningRule {
  /// Creates the rule.
  const TrimTextRule();

  static final RegExp _lineStartIndent = RegExp(r'(\n+)[ \t\u200C\u00A0]*');

  @override
  String apply(String input) {
    final text = input.replaceAllMapped(_lineStartIndent, (match) => match[1]!);
    return _trimEdges(text);
  }

  static String _trimEdges(String text) {
    var start = 0;
    var end = text.length;
    while (start < end && _isEdgeUnit(text.codeUnitAt(start))) {
      start++;
    }
    while (end > start && _isEdgeUnit(text.codeUnitAt(end - 1))) {
      end--;
    }
    return text.substring(start, end);
  }

  static bool _isEdgeUnit(int unit) =>
      isWhitespaceUnit(unit) ||
      unit == 0x200C || // zero-width non-joiner
      unit == 0x200E || // left-to-right mark
      unit == 0x200F; // right-to-left mark
}
