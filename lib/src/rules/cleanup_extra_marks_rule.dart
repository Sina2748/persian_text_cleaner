import '../cleaning_rule.dart';

/// Reduces repeated exclamation and question marks.
///
/// This is a port of Virastar's `cleanup_extra_marks` option. It:
///
/// * removes spaces between marks (`! ?` becomes `!?`),
/// * replaces repeated `!` with one `!`,
/// * replaces repeated `?` or `؟` with one (the last one wins), and
/// * writes a question mark before an exclamation mark (`!?` becomes `?!`).
///
/// Difference from Virastar: the steps are repeated until the text stops
/// changing, so that a mix such as `!?!?` is fully reduced instead of needing
/// several passes.
class CleanupExtraMarksRule extends CleaningRule {
  /// Creates the rule.
  const CleanupExtraMarksRule();

  static final RegExp _spaceBetweenMarks =
      RegExp(r'([\u061F?!]) +(?=[\u061F?!])');
  static final RegExp _repeatedBang = RegExp(r'!{2,}');
  static final RegExp _repeatedQuestion = RegExp(r'(\u061F|\?){2,}');
  static final RegExp _bangThenQuestion = RegExp(r'(!)[ \t]*([\u061F?])');

  @override
  String apply(String input) {
    var text = input;
    while (true) {
      final next = _onePass(text);
      if (next == text) {
        return text;
      }
      text = next;
    }
  }

  static String _onePass(String text) => text
      .replaceAllMapped(_spaceBetweenMarks, (match) => match[1]!)
      .replaceAll(_repeatedBang, '!')
      .replaceAllMapped(_repeatedQuestion, (match) => match[1]!)
      .replaceAllMapped(
        _bangThenQuestion,
        (match) => '${match[2]}${match[1]}',
      );
}
