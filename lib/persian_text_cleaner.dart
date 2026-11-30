/// Cleans and normalises Persian (Farsi) text.
///
/// To clean text for reading, use `PersianCleaner.standard`:
///
/// ```dart
/// final clean = PersianCleaner.standard.clean(text);
/// ```
///
/// To compare or search text, compare the results of `persianSearchKey`.
///
/// Everything the standard cleaner does is a small `CleaningRule` class, so you
/// can build a `PersianCleaner` from just the rules you want, and protect
/// regions such as URLs and code with `PreservedRegion`.
library;

export 'src/cleaning_rule.dart';
export 'src/persian_cleaner.dart';
export 'src/persian_search.dart';
export 'src/preserved_region.dart';
export 'src/rules/cleanup_extra_marks_rule.dart';
export 'src/rules/cleanup_kashidas_rule.dart';
export 'src/rules/cleanup_rlm_rule.dart';
export 'src/rules/cleanup_zwnj_late_rule.dart';
export 'src/rules/cleanup_zwnj_rule.dart';
export 'src/rules/collapse_line_breaks_rule.dart';
export 'src/rules/collapse_spaces_rule.dart';
export 'src/rules/decode_html_entities_rule.dart';
export 'src/rules/fix_arabic_letters_rule.dart';
export 'src/rules/fix_braces_spacing_inside_rule.dart';
export 'src/rules/fix_braces_spacing_rule.dart';
export 'src/rules/fix_dashes_rule.dart';
export 'src/rules/fix_diacritics_rule.dart';
export 'src/rules/fix_digits_rule.dart';
export 'src/rules/fix_english_quotes_pairs_rule.dart';
export 'src/rules/fix_english_quotes_rule.dart';
export 'src/rules/fix_hamzeh_rule.dart';
export 'src/rules/fix_misc_spacing_rule.dart';
export 'src/rules/fix_numeral_symbols_rule.dart';
export 'src/rules/fix_persian_glyphs_rule.dart';
export 'src/rules/fix_prefix_spacing_rule.dart';
export 'src/rules/fix_punctuation_rule.dart';
export 'src/rules/fix_punctuation_spacing_rule.dart';
export 'src/rules/fix_question_mark_rule.dart';
export 'src/rules/fix_suffix_misc_rule.dart';
export 'src/rules/fix_suffix_spacing_rule.dart';
export 'src/rules/fix_three_dots_rule.dart';
export 'src/rules/fold_for_search_rule.dart';
export 'src/rules/kashidas_as_parenthetic_rule.dart';
export 'src/rules/normalize_dates_rule.dart';
export 'src/rules/normalize_ellipsis_rule.dart';
export 'src/rules/normalize_line_endings_rule.dart';
export 'src/rules/normalize_markdown_braces_rule.dart';
export 'src/rules/normalize_markdown_lists_rule.dart';
export 'src/rules/remove_diacritics_rule.dart';
export 'src/rules/remove_spaces_before_ellipsis_rule.dart';
export 'src/rules/trim_text_rule.dart';
