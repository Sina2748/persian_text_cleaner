import '../cleaning_rule.dart';

/// Replaces Windows (`\r\n`) and old Mac (`\r`) line endings with `\n`.
///
/// This is a port of Virastar's `normalize_eol` option. Lone `\n` characters
/// are left as they are.
class NormalizeLineEndingsRule extends CleaningRule {
  /// Creates the rule.
  const NormalizeLineEndingsRule();

  // `\r\n` must come first so that a Windows line ending becomes one `\n`.
  static final RegExp _lineEnding = RegExp(r'\r\n|\r');

  @override
  String apply(String input) => input.replaceAll(_lineEnding, '\n');
}
