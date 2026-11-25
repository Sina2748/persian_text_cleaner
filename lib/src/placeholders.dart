/// Swaps pieces of text for placeholders and puts them back later.
///
/// A placeholder is an opening character, the number of the saved text written
/// with ten digit characters, and a closing character. All of them come from
/// the Unicode private-use area, so no cleaning rule changes or splits them,
/// and they are chosen from characters that do not occur in the text itself.
class PlaceholderStore {
  PlaceholderStore._(this._open, this._close, this._digits)
      : _pattern = RegExp('$_open([${_digits.join()}]+)$_close');

  /// Creates a store whose placeholder characters are not used in [text].
  ///
  /// Throws a [StateError] if the text uses so many private-use characters
  /// that twelve unused ones cannot be found.
  factory PlaceholderStore(String text) {
    final used = <int>{
      for (final rune in text.runes)
        if (rune >= _firstPrivateUse && rune <= _lastPrivateUse) rune,
    };
    final free = <String>[];
    for (var rune = _firstPrivateUse;
        rune <= _lastPrivateUse && free.length < 12;
        rune++) {
      if (!used.contains(rune)) {
        free.add(String.fromCharCode(rune));
      }
    }
    if (free.length < 12) {
      throw StateError(
        'The text uses too many private-use characters to protect parts of it.',
      );
    }
    return PlaceholderStore._(free[0], free[1], free.sublist(2));
  }

  static const int _firstPrivateUse = 0xE000;
  static const int _lastPrivateUse = 0xF8FF;

  final String _open;
  final String _close;
  final List<String> _digits;
  final RegExp _pattern;
  final List<String> _originals = [];

  /// Saves [original] and returns the placeholder that stands for it.
  String hide(String original) {
    _originals.add(original);
    final number = (_originals.length - 1).toString();
    final digits = StringBuffer();
    for (final unit in number.codeUnits) {
      digits.write(_digits[unit - 0x30]);
    }
    return '$_open$digits$_close';
  }

  /// Puts every saved text back in place of its placeholder.
  ///
  /// Saved text can itself contain placeholders of texts saved earlier, so this
  /// repeats until none is left.
  String restore(String text) {
    var current = text;
    for (var pass = 0; pass <= _originals.length; pass++) {
      var found = false;
      current = current.replaceAllMapped(_pattern, (match) {
        found = true;
        final index = _numberOf(match[1]!);
        return index < _originals.length ? _originals[index] : match[0]!;
      });
      if (!found) {
        break;
      }
    }
    return current;
  }

  int _numberOf(String digits) {
    final number = StringBuffer();
    for (final rune in digits.runes) {
      number.write(_digits.indexOf(String.fromCharCode(rune)));
    }
    return int.parse(number.toString());
  }
}
