import '../cleaning_rule.dart';

/// Fixes the spacing around punctuation marks.
///
/// This is a port of Virastar's `fix_spacing_for_punctuations` option. The
/// marks are `: ; , ؛ ، . ؟ ? !` (the Persian ones are U+061B, U+060C and
/// U+061F). The rule:
///
/// * removes spaces, tabs and ZWNJs before a mark,
/// * puts exactly one space after a mark, except at the end of a line or the
///   text,
/// * removes the space after the colon in a time such as `12: 30`,
/// * removes the space after the dot in a number such as `1. 5`,
/// * removes the space before common domain endings in `site. com`, and
/// * removes spaces between several marks in a row.
///
/// Warning: it does not know about URLs, file names, format strings or English
/// abbreviations, so `file.txt` becomes `file. txt`, `e.g.` becomes `e. g.` and
/// `%.2f` becomes `%. 2f`. Use it only on text without such things, until the
/// preserved regions of v0.4 exist.
///
/// Differences from Virastar: no space is left after a mark that ends a line
/// (Virastar can leave one or two), and the end of the text counts as
/// whitespace for the domain-ending step, as Virastar's padding makes it do.
class FixPunctuationSpacingRule extends CleaningRule {
  /// Creates the rule.
  const FixPunctuationSpacingRule();

  static const String _mark = r'[:;,\u061B\u060C.\u061F?!]';
  static const String _digit = r'[0-9\u06F0-\u06F9]';

  static final RegExp _spaceBefore = RegExp('[ \\t\\u200C]*($_mark)');
  static final RegExp _spaceAfter = RegExp('($_mark)[ \\t\\u200C]*');
  static final RegExp _timeColon = RegExp('($_digit+):\\s+($_digit+)');
  static final RegExp _numberDot = RegExp('($_digit+)\\. ($_digit+)');
  static final RegExp _domainEnding = RegExp(
    r'([\w\-_]+)\. (ir|com|org|net|info|edu|me)([\s/\\\])\u00BB:;.]|$)',
  );
  static final RegExp _spaceBetweenMarks =
      RegExp(r'([\u061F?!]) +(?=[\u061F?!])');

  @override
  String apply(String input) {
    final tight = input.replaceAllMapped(_spaceBefore, (match) => match[1]!);
    final spaced = tight.replaceAllMapped(_spaceAfter, (match) {
      final end = match.end;
      final endsLine = end == tight.length || tight[end] == '\n';
      return endsLine ? match[1]! : '${match[1]} ';
    });
    return spaced
        .replaceAllMapped(_timeColon, (match) => '${match[1]}:${match[2]}')
        .replaceAllMapped(_numberDot, (match) => '${match[1]}.${match[2]}')
        .replaceAllMapped(
          _domainEnding,
          (match) => '${match[1]}.${match[2]}${match[3]}',
        )
        .replaceAllMapped(_spaceBetweenMarks, (match) => match[1]!);
  }
}
