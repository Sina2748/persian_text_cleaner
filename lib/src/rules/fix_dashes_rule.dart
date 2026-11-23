import '../cleaning_rule.dart';

/// Replaces `---` with an em dash (U+2014) and `--` with an en dash (U+2013).
///
/// This is a port of Virastar's `fix_dashes` option. Triple dashes are handled
/// first, so `-----` becomes an em dash followed by an en dash.
class FixDashesRule extends CleaningRule {
  /// Creates the rule.
  const FixDashesRule();

  @override
  String apply(String input) =>
      input.replaceAll('---', '\u2014').replaceAll('--', '\u2013');
}
