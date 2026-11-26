import '../cleaning_rule.dart';

/// Replaces Arabic presentation-form glyphs with the standard letters.
///
/// This is a port of Virastar's `fix_persian_glyphs` option. Text copied from
/// PDFs, old web pages or some terminals can contain the shaped forms of
/// letters (isolated, initial, medial and final) from the Unicode blocks
/// "Arabic Presentation Forms-A" (U+FB50 to U+FDFF) and "-B" (U+FE70 to
/// U+FEFF), which look right on screen but do not match the ordinary letters
/// in search or comparison. Each of them becomes the ordinary letter, so a
/// shaped سلام written with four presentation forms becomes سلام again.
///
/// A few forms stand for more than one character:
///
/// * the lam-alef ligature (U+FEFC) becomes لا,
/// * the initial form of heh (U+FEEB) becomes a ZWNJ followed by heh, and the
///   final forms of yeh (U+FEF0, U+FEF2) become yeh followed by a ZWNJ,
///   because Virastar reads those shapes as a visual ZWNJ, and
/// * the forms of heh with a hamza above become heh and a combining hamza.
///
/// Differences from Virastar, which are fixes:
///
/// * the forms of alef with madda, hamza above and hamza below, and of waw
///   with hamza (U+FE81 to U+FE88) become the ordinary letters آ أ إ and ؤ.
///   Virastar's table maps them to the isolated presentation form instead,
///   which leaves them unchanged, and
/// * eight forms that Virastar does not map at all are handled: the isolated
///   forms of hamza (U+FE80) and alef (U+FE8D), both forms of teh marbuta
///   (U+FE93, U+FE94) and the isolated lam-alef ligatures (U+FEF5, U+FEF7,
///   U+FEF9, U+FEFB). Without them, a shaped word that starts with alef (such
///   as ایران) is only half converted.
///
/// Presentation forms of two or three letters, such as the beh-jim ligature
/// U+FC05, are not handled (neither does Virastar).
///
/// Run `CleanupZwnjRule` after this rule: it removes the ZWNJs that the visual
/// ZWNJ forms leave next to spaces or at the start of a word.
class FixPersianGlyphsRule extends CleaningRule {
  /// Creates the rule.
  const FixPersianGlyphsRule();

  static const Map<int, String> _replacements = {
    0x1C3: '\u0021',
    0xFB56: '\u067E',
    0xFB57: '\u067E',
    0xFB58: '\u067E',
    0xFB59: '\u067E',
    0xFB7A: '\u0686',
    0xFB7B: '\u0686',
    0xFB7C: '\u0686',
    0xFB7D: '\u0686',
    0xFB8A: '\u0698',
    0xFB8B: '\u0698',
    0xFB8E: '\u06A9',
    0xFB8F: '\u06A9',
    0xFB90: '\u06A9',
    0xFB91: '\u06A9',
    0xFB92: '\u06AF',
    0xFB93: '\u06AF',
    0xFB94: '\u06AF',
    0xFB95: '\u06AF',
    0xFBA4: '\u0647\u0654',
    0xFBA5: '\u0647\u0654',
    0xFBFC: '\u06CC',
    0xFBFD: '\u06CC',
    0xFBFE: '\u06CC',
    0xFBFF: '\u06CC',
    0xFE80: '\u0621',
    0xFE81: '\u0622',
    0xFE82: '\u0622',
    0xFE83: '\u0623',
    0xFE84: '\u0623',
    0xFE85: '\u0624',
    0xFE86: '\u0624',
    0xFE87: '\u0625',
    0xFE88: '\u0625',
    0xFE89: '\u0626',
    0xFE8A: '\u0626',
    0xFE8B: '\u0626',
    0xFE8C: '\u0626',
    0xFE8D: '\u0627',
    0xFE8E: '\u0627',
    0xFE8F: '\u0628',
    0xFE90: '\u0628',
    0xFE91: '\u0628',
    0xFE92: '\u0628',
    0xFE93: '\u0629',
    0xFE94: '\u0629',
    0xFE95: '\u062A',
    0xFE96: '\u062A',
    0xFE97: '\u062A',
    0xFE98: '\u062A',
    0xFE99: '\u062B',
    0xFE9A: '\u062B',
    0xFE9B: '\u062B',
    0xFE9C: '\u062B',
    0xFE9D: '\u062C',
    0xFE9E: '\u062C',
    0xFE9F: '\u062C',
    0xFEA0: '\u062C',
    0xFEA1: '\u062D',
    0xFEA2: '\u062D',
    0xFEA3: '\u062D',
    0xFEA4: '\u062D',
    0xFEA5: '\u062E',
    0xFEA6: '\u062E',
    0xFEA7: '\u062E',
    0xFEA8: '\u062E',
    0xFEA9: '\u062F',
    0xFEAA: '\u062F',
    0xFEAB: '\u0630',
    0xFEAC: '\u0630',
    0xFEAD: '\u0631',
    0xFEAE: '\u0631',
    0xFEAF: '\u0632',
    0xFEB0: '\u0632',
    0xFEB1: '\u0633',
    0xFEB2: '\u0633',
    0xFEB3: '\u0633',
    0xFEB4: '\u0633',
    0xFEB5: '\u0634',
    0xFEB6: '\u0634',
    0xFEB7: '\u0634',
    0xFEB8: '\u0634',
    0xFEB9: '\u0635',
    0xFEBA: '\u0635',
    0xFEBB: '\u0635',
    0xFEBC: '\u0635',
    0xFEBD: '\u0636',
    0xFEBE: '\u0636',
    0xFEBF: '\u0636',
    0xFEC0: '\u0636',
    0xFEC1: '\u0637',
    0xFEC2: '\u0637',
    0xFEC3: '\u0637',
    0xFEC4: '\u0637',
    0xFEC5: '\u0638',
    0xFEC6: '\u0638',
    0xFEC7: '\u0638',
    0xFEC8: '\u0638',
    0xFEC9: '\u0639',
    0xFECA: '\u0639',
    0xFECB: '\u0639',
    0xFECC: '\u0639',
    0xFECD: '\u063A',
    0xFECE: '\u063A',
    0xFECF: '\u063A',
    0xFED0: '\u063A',
    0xFED1: '\u0641',
    0xFED2: '\u0641',
    0xFED3: '\u0641',
    0xFED4: '\u0641',
    0xFED5: '\u0642',
    0xFED6: '\u0642',
    0xFED7: '\u0642',
    0xFED8: '\u0642',
    0xFED9: '\u06A9',
    0xFEDA: '\u06A9',
    0xFEDB: '\u06A9',
    0xFEDC: '\u06A9',
    0xFEDD: '\u0644',
    0xFEDE: '\u0644',
    0xFEDF: '\u0644',
    0xFEE0: '\u0644',
    0xFEE1: '\u0645',
    0xFEE2: '\u0645',
    0xFEE3: '\u0645',
    0xFEE4: '\u0645',
    0xFEE5: '\u0646',
    0xFEE6: '\u0646',
    0xFEE7: '\u0646',
    0xFEE8: '\u0646',
    0xFEE9: '\u0647',
    0xFEEA: '\u0647',
    0xFEEB: '\u200C\u0647',
    0xFEEC: '\u0647',
    0xFEED: '\u0648',
    0xFEEE: '\u0648',
    0xFEEF: '\u06CC',
    0xFEF0: '\u06CC\u200C',
    0xFEF1: '\u06CC',
    0xFEF2: '\u06CC\u200C',
    0xFEF3: '\u06CC',
    0xFEF4: '\u06CC',
    0xFEF5: '\u0644\u0622',
    0xFEF6: '\uFEF5',
    0xFEF7: '\u0644\u0623',
    0xFEF8: '\uFEF7',
    0xFEF9: '\u0644\u0625',
    0xFEFA: '\uFEF9',
    0xFEFB: '\u0644\u0627',
    0xFEFC: '\u0644\u0627',
  };

  @override
  String apply(String input) {
    final buffer = StringBuffer();
    for (final rune in input.runes) {
      final replacement = _replacements[rune];
      if (replacement == null) {
        buffer.writeCharCode(rune);
      } else {
        buffer.write(replacement);
      }
    }
    return buffer.toString();
  }
}
