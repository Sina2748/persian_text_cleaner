import '../cleaning_rule.dart';

/// Joins the verb prefixes می and نمی, and the prefix بی, to the next word
/// with a ZWNJ.
///
/// This is a port of Virastar's `fix_perfix_spacing` option (the name is
/// misspelled in Virastar). When the prefix is a whole word, written with a
/// single space after it, that space becomes a ZWNJ: `می رود` becomes
/// `می‌رود` and `بی خانمان` becomes `بی‌خانمان`.
///
/// Words that merely start with these letters, such as میز, are not touched,
/// because the rule needs the prefix to be followed by a space. The hazard is
/// the opposite one: a separate word that is spelled می or بی, such as the
/// month in `ماه می ۲۰۲۰`, is joined to the word after it too.
class FixPrefixSpacingRule extends CleaningRule {
  /// Creates the rule.
  const FixPrefixSpacingRule();

  static final RegExp _verbPrefix =
      RegExp(r'((\s|^)\u0646?\u0645\u06CC) ([^ ])');
  static final RegExp _beyPrefix = RegExp(r'((\s|^)\u0628\u06CC) ([^ ])');

  @override
  String apply(String input) => input
      .replaceAllMapped(_verbPrefix, _joinWithZwnj)
      .replaceAllMapped(_beyPrefix, _joinWithZwnj);

  static String _joinWithZwnj(Match match) => '${match[1]}\u200C${match[3]}';
}
