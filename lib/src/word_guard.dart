/// Matches one whitespace-separated word.
final RegExp wordPattern = RegExp(r'\S+');

final RegExp _latinRun = RegExp(r'[a-zA-Z\-_]{2,}');
final RegExp _printfDirective = RegExp(
  r"%(?:\d+\$)?[+-]?(?:[ 0]|'.{1})?-?\d*(?:\.\d+)?[bcdeEufFgGosxX]",
);
final RegExp _numericEntity = RegExp(r'&#\d+;');

/// Whether [word] should be left untouched by rules that work word by word.
///
/// A word is protected when it contains a run of two or more Latin letters,
/// hyphens or underscores (so `abc123`, `COVID-19` and `x-1` are protected,
/// while `a1` and `H2O` are not), a printf-style directive such as `%5d` or
/// `%1$s`, or a numeric HTML entity such as `&#123;`. These are Virastar's
/// guards for English words, format strings and entities.
bool isProtectedWord(String word) =>
    _latinRun.hasMatch(word) ||
    _printfDirective.hasMatch(word) ||
    _numericEntity.hasMatch(word);

/// Applies [transform] to every whitespace-separated word of [text] that is
/// not protected (see [isProtectedWord]), and leaves everything else as is.
String mapUnprotectedWords(
  String text,
  String Function(String word) transform,
) {
  return text.replaceAllMapped(wordPattern, (match) {
    final word = match[0]!;
    return isProtectedWord(word) ? word : transform(word);
  });
}
