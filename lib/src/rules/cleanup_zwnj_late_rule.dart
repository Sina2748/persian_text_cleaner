import '../cleaning_rule.dart';

/// Removes a ZWNJ after a character that does not join to the next letter.
///
/// This is the second of two ports of Virastar's `cleanup_zwnj` option (see
/// `CleanupZwnjRule`), which Virastar runs late, after spacing has been fixed.
/// Letters such as ا آ د ذ ر ز ژ و ؤ إ أ ة never connect to the letter after
/// them, so a ZWNJ there has no effect; it is removed, and so is a ZWNJ after
/// a few punctuation marks and symbols.
class CleanupZwnjLateRule extends CleaningRule {
  /// Creates the rule.
  const CleanupZwnjLateRule();

  static final RegExp _afterNonJoiner = RegExp(
    r'([\u0625\u0623\u0629\u0624\u0648\u0631\u0632\u0698\u0627\u0622\u062F\u0630\u060C\u061B,:\u00AB\u00BB\\/@#$\u066A\u00D7*()\u0640\-=|])\u200C',
  );

  @override
  String apply(String input) =>
      input.replaceAllMapped(_afterNonJoiner, (match) => match[1]!);
}
