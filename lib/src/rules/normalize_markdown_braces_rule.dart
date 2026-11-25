import '../cleaning_rule.dart';

/// Tidies the spacing inside and between Markdown brackets and parentheses.
///
/// This is a port of Virastar's `markdown_normalize_braces` option:
///
/// * `! [alt] (src)` becomes `![alt](src)`,
/// * `[text] (link)` becomes `[text](link)`,
/// * spaces just inside doubled brackets are removed, as in `[[ text ]]`,
///   `(( text ))`, `{{ text }}` and `{{{ text }}}`, and
/// * a space before the last closing bracket of such a pair is removed, as in
///   `[[text] ]`.
///
/// Difference from Virastar: the space after a Markdown image is kept.
/// Virastar removes it, which glues the following text to the image.
class NormalizeMarkdownBracesRule extends CleaningRule {
  /// Creates the rule.
  const NormalizeMarkdownBracesRule();

  static final RegExp _image = RegExp(r'! (\[.*?\])[ ]?(\(.*?\))');
  static final RegExp _linkGap = RegExp(r'(\[.*?\])[ \t]+(\(.*?\))');
  static final RegExp _insideParentheses = RegExp(r'\(\([ \t]*(.*?)[ \t]*\)\)');
  static final RegExp _insideBrackets = RegExp(r'\[\[[ \t]*(.*?)[ \t]*\]\]');
  static final RegExp _insideBraces = RegExp(r'\{\{[ \t]*(.*?)[ \t]*\}\}');
  static final RegExp _insideTripleBraces = RegExp(
    r'\{\{\{[ \t]*(.*?)[ \t]*\}\}\}',
  );
  static final RegExp _closeParentheses = RegExp(r'(\(\(.*\))[ \t]+(\))');
  static final RegExp _closeBrackets = RegExp(r'(\[\[.*\])[ \t]+(\])');
  static final RegExp _closeBraces = RegExp(r'(\{\{.*\})[ \t]+(\})');

  @override
  String apply(String input) => input
      .replaceAllMapped(_image, (match) => '!${match[1]}${match[2]}')
      .replaceAllMapped(_linkGap, (match) => '${match[1]}${match[2]}')
      .replaceAllMapped(_insideParentheses, (match) => '((${match[1]}))')
      .replaceAllMapped(_insideBrackets, (match) => '[[${match[1]}]]')
      .replaceAllMapped(_insideBraces, (match) => '{{${match[1]}}}')
      .replaceAllMapped(_insideTripleBraces, (match) => '{{{${match[1]}}}}')
      .replaceAllMapped(_closeParentheses, (match) => '${match[1]}${match[2]}')
      .replaceAllMapped(_closeBrackets, (match) => '${match[1]}${match[2]}')
      .replaceAllMapped(_closeBraces, (match) => '${match[1]}${match[2]}');
}
