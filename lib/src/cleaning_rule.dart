/// A single, self-contained text transformation.
///
/// Each rule does one job (for example, replacing Arabic letters with their
/// Persian equivalents) and should be idempotent: applying it twice gives the
/// same result as applying it once.
abstract class CleaningRule {
  /// Creates a rule.
  const CleaningRule();

  /// Returns [input] with this rule applied.
  String apply(String input);
}
