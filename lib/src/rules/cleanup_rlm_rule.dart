import '../cleaning_rule.dart';

/// Replaces right-to-left marks (U+200F) after Persian text with ZWNJs.
///
/// This is a port of Virastar's `cleanup_rlm` option. A right-to-left mark
/// that follows any character other than a Latin letter, a hyphen or an
/// underscore, or that starts the text, becomes a ZWNJ (U+200C). Run
/// `CleanupZwnjRule` after it to remove the ZWNJs that are not needed.
///
/// Difference from Virastar: every mark in a run of several is replaced.
/// Virastar replaces only the first, because its pattern uses up the character
/// in front of the next one, so it needs a second pass.
class CleanupRlmRule extends CleaningRule {
  /// Creates the rule.
  const CleanupRlmRule();

  static const String _zwnj = '\u200C';

  static final RegExp _marks = RegExp(r'(^|[^a-zA-Z\-_])(\u200F+)');

  @override
  String apply(String input) => input.replaceAllMapped(
        _marks,
        (match) => '${match[1]}${_zwnj * match[2]!.length}',
      );
}
