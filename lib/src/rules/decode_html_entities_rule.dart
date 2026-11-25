import '../cleaning_rule.dart';
import '../html_entities.dart';

/// Replaces HTML entities with the characters they stand for.
///
/// This is a port of Virastar's `decode_htmlentities` option. Numeric
/// entities (`&#65;`, `&#x41;`) and a small set of named ones are decoded: the
/// curly quotes `&lsquo; &rsquo; &ldquo; &rdquo;` and their relatives
/// (`&sbquo; &lsquor; &ldquor; &rsquor; &rdquor;`), `&apos;`, `&quot;`,
/// `&zwj;`, `&zwnj;`, `&not;` and `&shy;`. Other named entities, such as
/// `&amp;` and `&nbsp;`, are left as they are.
///
/// Difference from Virastar: a number above U+FFFF is decoded to the right
/// character (Virastar truncates it to a wrong one), and a number above
/// U+10FFFF is left alone.
///
/// This rule decodes everything it finds. To decode entities while keeping
/// others such as `&nbsp;` as they are, use the `decodeHtmlEntities` option of
/// `PersianCleaner` together with the preserved regions.
class DecodeHtmlEntitiesRule extends CleaningRule {
  /// Creates the rule.
  const DecodeHtmlEntitiesRule();

  @override
  String apply(String input) => decodeHtmlEntitiesText(input);
}
