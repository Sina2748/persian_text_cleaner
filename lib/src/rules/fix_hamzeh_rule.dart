import '../cleaning_rule.dart';

/// How a final heh followed by a hamzeh or yeh (as in خانهٔ من) is written.
enum HamzehStyle {
  /// Heh with a combining hamza above (U+0647 U+0654), as in خانهٔ.
  ///
  /// This is what Virastar does when its `fix_hamzeh` option is on.
  hamzaAbove,

  /// Heh, ZWNJ and Persian yeh (U+0647 U+200C U+06CC), as in خانه‌ی.
  ///
  /// This is what Virastar does when `fix_hamzeh` is off and
  /// `fix_suffix_spacing` is on.
  zwnjYeh,
}

/// Normalises the hamzeh written after a final heh.
///
/// This is a port of the hamzeh part of Virastar's options `fix_hamzeh`,
/// `fix_hamzeh_arabic` and `fix_suffix_spacing`. A heh followed by spaces,
/// ZWNJs or direction marks and then a yeh, or followed by a standalone hamza,
/// becomes the form chosen by [style]; this only happens after another
/// character and before whitespace, a ZWNJ, a direction mark or the end of the
/// text.
///
/// With [HamzehStyle.hamzaAbove] the precomposed ۀ and heh with a maddah above
/// also become heh with hamza above, and U+06C3 becomes teh marbuta. (That
/// last step is in Virastar's current source on GitHub but not in its npm
/// release 0.22.1.)
///
/// Set [arabicTehMarbuta] to turn the Arabic teh marbuta (ة) at the end of a
/// word into the same form, which Virastar offers as `fix_hamzeh_arabic`.
class FixHamzehRule extends CleaningRule {
  /// Creates the rule.
  const FixHamzehRule({
    this.style = HamzehStyle.hamzaAbove,
    this.arabicTehMarbuta = false,
  });

  /// How the result is written.
  final HamzehStyle style;

  /// Whether a word-final Arabic teh marbuta (ة) is converted too.
  final bool arabicTehMarbuta;

  static final RegExp _tehMarbutaAtWordEnd = RegExp(
    r'(\S)\u0629([\s\u200C\u200E]|$)',
  );
  static final RegExp _hehYehWithMarks = RegExp(
    r'(\S)(\u0647[\s\u200C\u200E]+[\u06CC\u064A])([\s\u200C\u200E]|$)',
  );
  static final RegExp _hehHamzaWithMarks = RegExp(
    r'(\S)(\u0647[\s\u200C\u200E]?\u0621)([\s\u200C\u200E]|$)',
  );
  static final RegExp _precomposed = RegExp(r'\u06C0|\u0647\u0653');

  static final RegExp _hehYeh = RegExp(
    r'(\S)(\u0647[\s\u200C]+[\u06CC\u064A])([\s\u200C]|$)',
  );
  static final RegExp _hehHamza = RegExp(
    r'(\S)(\u0647[\s\u200C]?\u0621)([\s\u200C]|$)',
  );
  static final RegExp _hehHamzaAbove = RegExp(
    r'(\S)(\u0647[\s\u200C]?\u0654)([\s\u200C]|$)',
  );

  @override
  String apply(String input) => switch (style) {
        HamzehStyle.hamzaAbove => _applyHamzaAbove(input),
        HamzehStyle.zwnjYeh => _applyZwnjYeh(input),
      };

  String _applyHamzaAbove(String input) {
    var text = input;
    if (arabicTehMarbuta) {
      text = text.replaceAllMapped(
        _tehMarbutaAtWordEnd,
        (match) => '${match[1]}\u0647\u0654${match[2]}',
      );
    }
    String joined(Match match) => '${match[1]}\u0647\u0654${match[3]}';
    return text
        .replaceAll('\u06C3', '\u0629')
        .replaceAllMapped(_hehYehWithMarks, joined)
        .replaceAllMapped(_hehHamzaWithMarks, joined)
        .replaceAll(_precomposed, '\u0647\u0654');
  }

  String _applyZwnjYeh(String input) {
    var text = input;
    if (arabicTehMarbuta) {
      text = text.replaceAllMapped(
        _tehMarbutaAtWordEnd,
        (match) => '${match[1]}\u0647\u200C\u06CC${match[2]}',
      );
    }
    String joined(Match match) => '${match[1]}\u0647\u200C\u06CC${match[3]}';
    return text
        .replaceAllMapped(_hehYeh, joined)
        .replaceAllMapped(_hehHamza, joined)
        .replaceAllMapped(_hehHamzaAbove, joined);
  }
}
