import '../cleaning_rule.dart';

/// Tidies Markdown lists.
///
/// This is a port of Virastar's `markdown_normalize_lists` option:
///
/// * a middle dot (U+00B7) followed by whitespace at the start of a line
///   becomes a dash and a space, and
/// * blank lines between two list items that start with `*`, two that start
///   with `-` and two headings that start with `#` are removed.
///
/// Difference from Virastar: the first line of the text counts as the start of
/// a line. Virastar's padding space stops it from recognising an item there, so
/// it leaves blank lines after a list that begins the text.
class NormalizeMarkdownListsRule extends CleaningRule {
  /// Creates the rule.
  const NormalizeMarkdownListsRule();

  static final RegExp _middleDot = RegExp(r'(^|\n)\u00B7\s');
  static final RegExp _starItems = RegExp(r'((\n|^)\*.*?)\n+(?=\n\*)');
  static final RegExp _dashItems = RegExp(r'((\n|^)-.*?)\n+(?=\n-)');
  static final RegExp _headings = RegExp(r'((\n|^)#.*?)\n+(?=\n#)');

  @override
  String apply(String input) => input
      .replaceAllMapped(_middleDot, (match) => '${match[1]}- ')
      .replaceAllMapped(_starItems, (match) => match[1]!)
      .replaceAllMapped(_dashItems, (match) => match[1]!)
      .replaceAllMapped(_headings, (match) => match[1]!);
}
