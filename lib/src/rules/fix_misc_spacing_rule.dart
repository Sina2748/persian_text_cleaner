import '../cleaning_rule.dart';

/// Removes the space before some small parenthesised and bracketed items.
///
/// This is a port of Virastar's `fix_misc_spacing` option:
///
/// * the space before a parenthesised honorific abbreviation, one of
///   `(ص)`, `(عج)`, `(س)`, `(ع)` and `(ره)`, is removed, and
/// * the space before a bracketed number such as `[12]` is removed.
class FixMiscSpacingRule extends CleaningRule {
  /// Creates the rule.
  const FixMiscSpacingRule();

  // ص, عج, س, ع and ره.
  static final RegExp _honorific = RegExp(
    r' \((\u0635|\u0639\u062C|\u0633|\u0639|\u0631\u0647)\)',
  );
  static final RegExp _bracketedNumber = RegExp(r' \[([0-9\u06F0-\u06F9]+)\]');

  @override
  String apply(String input) => input
      .replaceAllMapped(_honorific, (match) => '(${match[1]})')
      .replaceAllMapped(_bracketedNumber, (match) => '[${match[1]}]');
}
