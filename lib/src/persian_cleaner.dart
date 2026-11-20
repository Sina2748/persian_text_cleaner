import 'cleaning_rule.dart';

/// Applies a list of [CleaningRule]s to text, in order.
class PersianCleaner {
  /// Creates a cleaner that applies [rules] in the order given.
  const PersianCleaner(this.rules);

  /// The rules this cleaner applies, in order.
  final List<CleaningRule> rules;

  /// Returns [input] after every rule has been applied in order.
  String clean(String input) {
    var text = input;
    for (final rule in rules) {
      text = rule.apply(text);
    }
    return text;
  }
}
