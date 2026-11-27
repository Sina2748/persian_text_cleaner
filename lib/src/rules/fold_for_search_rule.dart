import '../cleaning_rule.dart';

/// Folds spelling variants together, so that text can be compared or searched.
///
/// Unlike the other rules, this one is not a port of a Virastar option and it
/// is not meant for text that people will read: it throws information away.
/// Apply it to both the text and the query, and compare the results. It:
///
/// * removes all Arabic diacritics and combining marks (U+064B to U+065F and
///   U+0670), which includes the hamza and maddah written above a letter,
/// * removes kashidas (U+0640),
/// * removes ZWNJ, ZWJ, the direction marks and embeddings, the soft hyphen and
///   the byte order mark, so that کتاب‌ها and کتابها become the same,
/// * turns teh marbuta (ة) and the heh with a hamza above (ۀ) into heh (ه),
/// * turns alef with madda, hamza above or hamza below, and alef wasla
///   (آ أ إ ٱ) into plain alef (ا), because many people type آب as اب,
/// * turns the no-break space into a space, and
/// * turns Persian (U+06F0 to U+06F9) and Arabic-Indic (U+0660 to U+0669)
///   digits into English digits.
///
/// It does not change Arabic kaf and yeh into the Persian letters, and it does
/// not convert the shaped presentation forms; run `FixArabicLettersRule` and
/// `FixPersianGlyphsRule` before it, as `PersianCleaner.search` does.
class FoldForSearchRule extends CleaningRule {
  /// Creates the rule.
  const FoldForSearchRule();

  @override
  String apply(String input) {
    final buffer = StringBuffer();
    for (final rune in input.runes) {
      if (_isDropped(rune)) {
        continue;
      }
      buffer.writeCharCode(_fold(rune));
    }
    return buffer.toString();
  }

  static bool _isDropped(int rune) =>
      rune == 0x0640 || // kashida
      (rune >= 0x064B && rune <= 0x065F) || // Arabic combining marks
      rune == 0x0670 || // superscript alef
      rune == 0x200C || // zero-width non-joiner
      rune == 0x200D || // zero-width joiner
      rune == 0x200E || // left-to-right mark
      rune == 0x200F || // right-to-left mark
      (rune >= 0x202A && rune <= 0x202E) || // direction embeddings
      (rune >= 0x2066 && rune <= 0x2069) || // direction isolates
      rune == 0x00AD || // soft hyphen
      rune == 0xFEFF; // byte order mark

  static int _fold(int rune) {
    if (rune >= 0x0660 && rune <= 0x0669) {
      return 0x30 + (rune - 0x0660);
    }
    if (rune >= 0x06F0 && rune <= 0x06F9) {
      return 0x30 + (rune - 0x06F0);
    }
    return switch (rune) {
      0x0629 || 0x06C0 => 0x0647, // teh marbuta, heh with hamza -> heh
      0x0622 || 0x0623 || 0x0625 || 0x0671 => 0x0627, // alef variants -> alef
      0x00A0 => 0x20, // no-break space -> space
      _ => rune,
    };
  }
}
