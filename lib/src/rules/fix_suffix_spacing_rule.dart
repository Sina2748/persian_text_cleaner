import '../cleaning_rule.dart';

/// Joins common suffixes that are written as separate words to the word
/// before them with a ZWNJ.
///
/// This is a port of Virastar's `fix_suffix_spacing` option. When a Persian
/// letter (or a diacritic) is followed by a single space and then one of these
/// suffixes, the space becomes a ZWNJ:
///
/// * the plural ها and های, as in `کتاب ها` becoming `کتاب‌ها`,
/// * the pronoun endings ام ات اش ای اید ایم اند مان تان شان,
/// * the comparative تر, تری and ترین, and
/// * the possessive plurals هایی هایم هایت هایش هایمان هایتان هایشان.
///
/// The suffix must be followed by whitespace, punctuation, a quote or a
/// bracket, or the end of the text.
///
/// Virastar warns that this can be wrong because some of these suffixes can
/// also be separate words (for example `تر` meaning wet), so it is only a
/// good fit for text where that is unlikely.
class FixSuffixSpacingRule extends CleaningRule {
  /// Creates the rule.
  const FixSuffixSpacingRule();

  // The 41 letters Virastar treats as Persian (including the Arabic teh
  // marbuta, yeh and kaf) plus the diacritics U+064B to U+0652.
  static const String _letters =
      r'\u0621\u0627\u0622\u0623\u0625\u0626\u0624\u0628\u067E\u062A\u062B\u062C\u0686\u062D\u062E\u062F\u0630\u0631\u0632\u0698\u0633\u0634\u0635\u0636\u0637\u0638\u0639\u063A\u0641\u0642\u06A9\u06AF\u0644\u0645\u0646\u0648\u0647\u06CC\u0629\u064A\u0643\u064B-\u0652';

  // What may follow a suffix: whitespace, punctuation, quotes and brackets.
  static const String _afterChars =
      r'''\s.,;\u060C\u061B!\u061F?"'()[\]{}\u201C\u201D\u00AB\u00BB''';

  static const String _head = '([$_letters]) ';
  static const String _end = '(?:[$_afterChars]|\$)';

  static final RegExp _plural = RegExp('$_head(\\u0647\\u0627(\\u06CC)?$_end)');
  static final RegExp _pronoun = RegExp(
    '$_head((\\u0627\\u0645|\\u0627\\u062A|\\u0627\\u0634|\\u0627\\u06CC|'
    '\\u0627\\u06CC\\u062F|\\u0627\\u06CC\\u0645|\\u0627\\u0646\\u062F|'
    '\\u0645\\u0627\\u0646|\\u062A\\u0627\\u0646|\\u0634\\u0627\\u0646)$_end)',
  );
  static final RegExp _comparative = RegExp(
    '$_head(\\u062A\\u0631((\\u06CC)|(\\u06CC\\u0646))?$_end)',
  );
  static final RegExp _possessivePlural = RegExp(
    '$_head((\\u0647\\u0627\\u06CC\\u06CC|\\u0647\\u0627\\u06CC\\u0645|'
    '\\u0647\\u0627\\u06CC\\u062A|\\u0647\\u0627\\u06CC\\u0634|'
    '\\u0647\\u0627\\u06CC\\u0645\\u0627\\u0646|\\u0647\\u0627\\u06CC\\u062A\\u0627\\u0646|'
    '\\u0647\\u0627\\u06CC\\u0634\\u0627\\u0646)$_end)',
  );

  @override
  String apply(String input) => input
      .replaceAllMapped(_plural, _joinWithZwnj)
      .replaceAllMapped(_pronoun, _joinWithZwnj)
      .replaceAllMapped(_comparative, _joinWithZwnj)
      .replaceAllMapped(_possessivePlural, _joinWithZwnj);

  static String _joinWithZwnj(Match match) => '${match[1]}\u200C${match[2]}';
}
