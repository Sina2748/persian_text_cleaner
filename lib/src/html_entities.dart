/// The named HTML entities that are decoded, keyed as they appear after the
/// ampersand. These are the ones Virastar knows: curly quotes, the apostrophe,
/// the quotation mark, the zero-width joiners and the not sign and soft hyphen.
const Map<String, String> namedHtmlEntities = {
  'sbquo;': '\u201A',
  'lsquo;': '\u2018',
  'lsquor;': '\u201A',
  'ldquo;': '\u201C',
  'ldquor;': '\u201E',
  'rdquo;': '\u201D',
  'rdquor;': '\u201D',
  'rsquo;': '\u2019',
  'rsquor;': '\u2019',
  'apos;': "'",
  'QUOT;': '"',
  'QUOT': '"',
  'quot;': '"',
  'quot': '"',
  'zwj;': '\u200D',
  'ZWNJ;': '\u200C',
  'zwnj;': '\u200C',
  'not;': '\u00AC',
  'shy;': '\u00AD',
};

final RegExp _entity = RegExp(r'&(#?[^;\W]+;?)');
final RegExp _decimal = RegExp(r'^#(\d+);?$');
final RegExp _hexadecimal = RegExp(r'^#[Xx]([A-Fa-f0-9]+);?');

/// Replaces numeric entities and the known named entities in [text] with the
/// characters they stand for. Everything else is left as it is.
///
/// A number above U+10FFFF (or too large to read) is not a character, so that
/// entity is left alone.
String decodeHtmlEntitiesText(String text) {
  return text.replaceAllMapped(_entity, (match) {
    final body = match[1]!;
    final decimal = _decimal.firstMatch(body);
    if (decimal != null) {
      return _fromCodePoint(int.tryParse(decimal[1]!), match[0]!);
    }
    final hexadecimal = _hexadecimal.firstMatch(body);
    if (hexadecimal != null) {
      return _fromCodePoint(
        int.tryParse(hexadecimal[1]!, radix: 16),
        match[0]!,
      );
    }
    final hasSemicolon = body.endsWith(';');
    final withoutSemicolon =
        hasSemicolon ? body.substring(0, body.length - 1) : body;
    final named = namedHtmlEntities[withoutSemicolon] ??
        (hasSemicolon ? namedHtmlEntities[body] : null);
    return named ?? match[0]!;
  });
}

String _fromCodePoint(int? codePoint, String original) {
  if (codePoint == null || codePoint > 0x10FFFF) {
    return original;
  }
  return String.fromCharCode(codePoint);
}
