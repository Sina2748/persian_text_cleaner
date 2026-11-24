import '../cleaning_rule.dart';

/// Cleans up zero-width non-joiners (ZWNJ, U+200C).
///
/// This is the first of two ports of Virastar's `cleanup_zwnj` option, which
/// Virastar applies early and again late (see `CleanupZwnjLateRule`). It:
///
/// * converts soft hyphens (U+00AD) and not signs (U+00AC) to ZWNJ,
/// * replaces several ZWNJs in a row with one,
/// * removes a ZWNJ next to whitespace, digits, English word characters,
///   brackets, quotes and most punctuation, and
/// * removes a ZWNJ at the start or end of any line.
class CleanupZwnjRule extends CleaningRule {
  /// Creates the rule.
  const CleanupZwnjRule();

  // Characters that never need a ZWNJ next to them: word characters,
  // whitespace, digits (English and Persian), brackets, quotes, punctuation
  // and a few symbols.
  static const String _neighbour =
      r'[\w\s0-9\u06F0-\u06F9\[\](){}\u00AB\u00BB\u201C\u201D.\u2026,:;?!$%@#*=+\-/\\\u060C\u061B\u066B\u066C\u00D7\u066A\u061F\u0640]';

  static final RegExp _repeated = RegExp(r'\u200C{2,}');
  static final RegExp _beforeNeighbour = RegExp('\\u200C($_neighbour)');
  static final RegExp _afterNeighbour = RegExp('($_neighbour)\\u200C');
  static final RegExp _atLineEdge = RegExp(r'^\u200C|\u200C$', multiLine: true);

  @override
  String apply(String input) => input
      .replaceAll('\u00AD', '\u200C')
      .replaceAll('\u00AC', '\u200C')
      .replaceAll(_repeated, '\u200C')
      .replaceAllMapped(_beforeNeighbour, (match) => match[1]!)
      .replaceAllMapped(_afterNeighbour, (match) => match[1]!)
      .replaceAll(_atLineEdge, '');
}
