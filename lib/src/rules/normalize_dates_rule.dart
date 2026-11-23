import '../cleaning_rule.dart';

/// Rewrites dates written as day, month and four-digit year as
/// `year/month/day`.
///
/// This is a port of Virastar's `normalize_dates` option. It finds one or two
/// digits, a `/` or `-`, one or two digits, the same delimiter again and four
/// digits (English or Persian digits), so `05-01-2024` and `5/1/2024` become
/// `2024/01/05` and `2024/1/5`. The delimiter in the result is always `/`.
///
/// Dates that already start with the year, such as `1403/01/05`, are left
/// alone. The rule cannot tell day-month-year from month-day-year, and it will
/// also match the last digits of a longer number, as Virastar does.
class NormalizeDatesRule extends CleaningRule {
  /// Creates the rule.
  const NormalizeDatesRule();

  static final RegExp _date = RegExp(
    r'([0-9\u06F0-\u06F9]{1,2})([/-])([0-9\u06F0-\u06F9]{1,2})\2([0-9\u06F0-\u06F9]{4})',
  );

  @override
  String apply(String input) => input.replaceAllMapped(
        _date,
        (match) => '${match[4]}/${match[3]}/${match[1]}',
      );
}
