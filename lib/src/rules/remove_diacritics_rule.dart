import '../characters.dart';
import '../cleaning_rule.dart';

/// Removes all Arabic diacritics (harakat), U+064B to U+0652.
///
/// This is a port of Virastar's `remove_diacritics` option, which is off by
/// default there. It is meant for search-style normalisation. Use
/// `FixDiacriticsRule` instead when the diacritics should stay.
class RemoveDiacriticsRule extends CleaningRule {
  /// Creates the rule.
  const RemoveDiacriticsRule();

  static final RegExp _diacritics = RegExp('$diacriticClass+');

  @override
  String apply(String input) => input.replaceAll(_diacritics, '');
}
