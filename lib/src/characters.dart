/// A regular-expression character class that matches one of the eight Arabic
/// diacritics U+064B to U+0652: fathatan, dammatan, kasratan, fatha, damma,
/// kasra, shadda and sukun.
///
/// It is a raw string holding regex escapes, so interpolate it into a pattern
/// string, for example `RegExp('($diacriticClass)+')`.
const String diacriticClass = r'[\u064B-\u0652]';

/// Whether the UTF-16 code unit [unit] is whitespace in the sense of `\s` in
/// an ECMAScript regular expression (which is also what Virastar uses).
///
/// This covers tab, line feed, vertical tab, form feed, carriage return,
/// space, no-break space, the byte order mark, the line and paragraph
/// separators and the Unicode space separators.
bool isWhitespaceUnit(int unit) =>
    (unit >= 0x09 && unit <= 0x0D) ||
    unit == 0x20 ||
    unit == 0xA0 ||
    unit == 0x1680 ||
    (unit >= 0x2000 && unit <= 0x200A) ||
    unit == 0x2028 ||
    unit == 0x2029 ||
    unit == 0x202F ||
    unit == 0x205F ||
    unit == 0x3000 ||
    unit == 0xFEFF;
