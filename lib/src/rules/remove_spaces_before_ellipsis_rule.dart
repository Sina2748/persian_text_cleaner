import '../cleaning_rule.dart';

/// Removes spaces and tabs right before an ellipsis character (U+2026).
///
/// This is a port of Virastar's `remove_spaces_before_ellipsis` option.
class RemoveSpacesBeforeEllipsisRule extends CleaningRule {
  /// Creates the rule.
  const RemoveSpacesBeforeEllipsisRule();

  static final RegExp _spacesBefore = RegExp(r'[ \t]*\u2026');

  @override
  String apply(String input) => input.replaceAll(_spacesBefore, '\u2026');
}
