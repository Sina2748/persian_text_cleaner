import '../characters.dart';
import '../cleaning_rule.dart';

/// Tidies the placement of Arabic diacritics (harakat).
///
/// This is a port of Virastar's `fix_diacritics` option. It:
///
/// * removes ZWNJs that sit right before a diacritic,
/// * collapses a diacritic repeated several times in a row into one, and
/// * removes spaces between a character and a diacritic that follows it.
///
/// Virastar removes only one ZWNJ before a diacritic here and relies on its
/// separate ZWNJ cleanup to merge duplicates earlier; this rule removes all of
/// them at once so that it gives the same result when applied twice.
///
/// To remove diacritics altogether, use `RemoveDiacriticsRule` instead.
class FixDiacriticsRule extends CleaningRule {
  /// Creates the rule.
  const FixDiacriticsRule();

  static final RegExp _zwnjBeforeDiacritic = RegExp('\u200C+($diacriticClass)');
  static final RegExp _repeatedDiacritic = RegExp('($diacriticClass)\\1+');
  static final RegExp _spacesBeforeDiacritic = RegExp(
    '(\\S) +($diacriticClass)',
  );

  @override
  String apply(String input) => input
      .replaceAllMapped(_zwnjBeforeDiacritic, (match) => match[1]!)
      .replaceAllMapped(_repeatedDiacritic, (match) => match[1]!)
      .replaceAllMapped(
        _spacesBeforeDiacritic,
        (match) => '${match[1]}${match[2]}',
      );
}
