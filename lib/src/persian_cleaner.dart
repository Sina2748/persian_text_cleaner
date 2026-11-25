import 'cleaning_rule.dart';
import 'html_entities.dart';
import 'placeholders.dart';
import 'preserved_region.dart';
import 'region_patterns.dart';

/// Applies a list of [CleaningRule]s to text, in order.
///
/// Optionally, some regions of the text can be protected so that no rule
/// changes them; see [preserve].
class PersianCleaner {
  /// Creates a cleaner that applies [rules] in the order given.
  ///
  /// The [preserve] regions are protected while the rules run. With
  /// [decodeHtmlEntities], HTML entities are decoded before the rules run (see
  /// [decodeHtmlEntities]).
  const PersianCleaner(
    this.rules, {
    this.preserve = const [],
    this.decodeHtmlEntities = false,
  });

  /// The rules this cleaner applies, in order.
  final List<CleaningRule> rules;

  /// The kinds of text that are protected while the rules run.
  ///
  /// Each region is replaced by a placeholder before the first rule runs and
  /// put back exactly as it was after the last one. Regions are protected in
  /// the order of the [PreservedRegion] values, whatever the order of this
  /// list. Use [PreservedRegion.defaults] for the set Virastar protects.
  final List<PreservedRegion> preserve;

  /// Whether HTML entities are decoded before the rules run.
  ///
  /// This is Virastar's `decode_htmlentities` option; see
  /// `DecodeHtmlEntitiesRule` for what is decoded. It happens after the
  /// [PreservedRegion.nbsps] region has been protected and before the
  /// [PreservedRegion.entities] region is, so with both of those in [preserve]
  /// the entities that can be decoded are decoded, and `&nbsp;` and the unknown
  /// ones are kept as they are.
  final bool decodeHtmlEntities;

  /// Returns [input] after every rule has been applied in order.
  String clean(String input) {
    if (preserve.isEmpty && !decodeHtmlEntities) {
      return _applyRules(input);
    }
    final store = PlaceholderStore(input);
    var text = input;
    for (final region in PreservedRegion.values) {
      if (region == PreservedRegion.entities && decodeHtmlEntities) {
        text = decodeHtmlEntitiesText(text);
      }
      if (preserve.contains(region)) {
        for (final pattern in regionPatterns[region]!) {
          text = pattern.hide(text, store);
        }
      }
    }
    return store.restore(_applyRules(text));
  }

  String _applyRules(String input) {
    var text = input;
    for (final rule in rules) {
      text = rule.apply(text);
    }
    return text;
  }
}
