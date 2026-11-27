import 'cleaning_rule.dart';
import 'html_entities.dart';
import 'placeholders.dart';
import 'preserved_region.dart';
import 'region_patterns.dart';
import 'rules/cleanup_extra_marks_rule.dart';
import 'rules/cleanup_kashidas_rule.dart';
import 'rules/cleanup_rlm_rule.dart';
import 'rules/cleanup_zwnj_late_rule.dart';
import 'rules/cleanup_zwnj_rule.dart';
import 'rules/collapse_line_breaks_rule.dart';
import 'rules/collapse_spaces_rule.dart';
import 'rules/fix_arabic_letters_rule.dart';
import 'rules/fix_braces_spacing_inside_rule.dart';
import 'rules/fix_braces_spacing_rule.dart';
import 'rules/fix_dashes_rule.dart';
import 'rules/fix_diacritics_rule.dart';
import 'rules/fix_digits_rule.dart';
import 'rules/fix_english_quotes_pairs_rule.dart';
import 'rules/fix_english_quotes_rule.dart';
import 'rules/fix_hamzeh_rule.dart';
import 'rules/fix_misc_spacing_rule.dart';
import 'rules/fix_numeral_symbols_rule.dart';
import 'rules/fix_persian_glyphs_rule.dart';
import 'rules/fix_prefix_spacing_rule.dart';
import 'rules/fix_punctuation_rule.dart';
import 'rules/fix_punctuation_spacing_rule.dart';
import 'rules/fix_question_mark_rule.dart';
import 'rules/fix_suffix_misc_rule.dart';
import 'rules/fix_suffix_spacing_rule.dart';
import 'rules/fix_three_dots_rule.dart';
import 'rules/fold_for_search_rule.dart';
import 'rules/kashidas_as_parenthetic_rule.dart';
import 'rules/normalize_dates_rule.dart';
import 'rules/normalize_ellipsis_rule.dart';
import 'rules/normalize_line_endings_rule.dart';
import 'rules/normalize_markdown_braces_rule.dart';
import 'rules/normalize_markdown_lists_rule.dart';
import 'rules/remove_spaces_before_ellipsis_rule.dart';
import 'rules/trim_text_rule.dart';

/// Applies a list of [CleaningRule]s to text, in order.
///
/// Optionally, some regions of the text can be protected so that no rule
/// changes them; see [preserve]. Most people will want one of the ready-made
/// cleaners, [standard] and [search].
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

  /// Cleans Persian text for reading: every rule in this package, in the order
  /// Virastar applies them, with Virastar's default protected regions (URLs,
  /// code, HTML, front matter and entities) and entity decoding.
  ///
  /// This is the whole of Virastar, so it makes many small changes to spacing,
  /// punctuation, digits and ZWNJs. Some rules guess: for example the month
  /// "می" can be joined to the word after it, `file.txt` can become
  /// `file. txt` outside a URL, and apostrophes in English text can be taken for
  /// quotes. If your text contains such things, build your own cleaner from the
  /// rules you want, starting from the order in `example/main.dart`.
  static const PersianCleaner standard = PersianCleaner(
    [
      NormalizeLineEndingsRule(),
      FixPersianGlyphsRule(),
      FixArabicLettersRule(),
      FixDashesRule(),
      FixThreeDotsRule(),
      NormalizeEllipsisRule(),
      RemoveSpacesBeforeEllipsisRule(),
      FixEnglishQuotesPairsRule(),
      FixEnglishQuotesRule(),
      FixHamzehRule(),
      CleanupRlmRule(),
      CleanupZwnjRule(),
      FixDigitsRule(),
      FixNumeralSymbolsRule(),
      FixPunctuationRule(),
      FixQuestionMarkRule(),
      NormalizeDatesRule(),
      FixPrefixSpacingRule(),
      FixSuffixSpacingRule(),
      FixSuffixMiscRule(),
      FixBracesSpacingRule(),
      CleanupExtraMarksRule(),
      FixPunctuationSpacingRule(),
      KashidasAsParentheticRule(),
      CleanupKashidasRule(),
      NormalizeMarkdownBracesRule(),
      NormalizeMarkdownListsRule(),
      FixBracesSpacingInsideRule(),
      FixMiscSpacingRule(),
      FixDiacriticsRule(),
      CollapseSpacesRule(),
      CleanupZwnjLateRule(),
      CollapseLineBreaksRule(),
      TrimTextRule(),
    ],
    preserve: PreservedRegion.defaults,
    decodeHtmlEntities: true,
  );

  /// Folds spelling variants together, for comparing or searching text.
  ///
  /// This converts shaped presentation forms and Arabic kaf and yeh, then
  /// applies `FoldForSearchRule`. The result is not meant to be read; see
  /// `persianSearchKey` for the usual way to use it.
  static const PersianCleaner search = PersianCleaner([
    FixPersianGlyphsRule(),
    FixArabicLettersRule(),
    FoldForSearchRule(),
  ]);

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
