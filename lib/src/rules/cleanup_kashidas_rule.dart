import '../cleaning_rule.dart';

/// Removes kashidas (tatweel, U+0640) used for stretching words.
///
/// This is a port of Virastar's `cleanup_kashidas` option:
///
/// * a kashida between two numbers becomes an en dash (U+2013), and
/// * kashidas after a character that is neither whitespace nor a dot are
///   removed, unless whitespace, a dot or the end of the text follows.
///
/// As in Virastar, a run of several kashidas before whitespace or a dot is
/// shortened to one kashida, not removed completely.
class CleanupKashidasRule extends CleaningRule {
  /// Creates the rule.
  const CleanupKashidasRule();

  static final RegExp _betweenNumbers = RegExp(
    r'([0-9\u06F0-\u06F9]+)\u0640+([0-9\u06F0-\u06F9]+)',
  );
  static final RegExp _insideWord = RegExp(r'([^\s.])\u0640+(?![\s.]|$)');

  @override
  String apply(String input) => input
      .replaceAllMapped(
          _betweenNumbers, (match) => '${match[1]}\u2013${match[2]}')
      .replaceAllMapped(_insideWord, (match) => match[1]!);
}
