# Rules checklist

A port plan for every option in [Virastar](https://github.com/brothersincode/virastar)
(GitHub master lists 47 options; the npm release 0.22.1 has 45, because the
code-block and inline-code preservers were added after that release).

Status: **done** = ported and tested, **partial** = some of the behaviour
ported, **todo** = not started.

Before porting a rule, run Virastar with only that option enabled
(`tool/virastar_reference.js`) to get expected outputs, then write the tests
first. Add every false positive you find to the tests.

## v0.1: safe and deterministic

| Option | Default | What it does | Status |
| --- | --- | --- | --- |
| `fix_misc_non_persian_chars` | on | Arabic/Urdu/Pashto/Uyghur kaf, yeh and heh variants become the Persian letters | **done** (`FixArabicLettersRule`) |
| `fix_arabic_numbers` | on | Arabic-Indic digits become Persian digits | **done** (`FixDigitsRule`) |
| `fix_english_numbers` | on | English digits become Persian digits, per word, with guards | **done** (`FixDigitsRule`) |
| `cleanup_spacing` | on | Runs of spaces become one; whitespace-only lines are cleaned | **partial** (`CollapseSpacesRule`: runs of spaces only) |
| `normalize_eol` | on | Windows and old Mac line endings become `\n` | **done** (`NormalizeLineEndingsRule`) |
| `fix_persian_glyphs` | on | Presentation-form glyphs become standard letters (needs the glyph table from Virastar's source) | todo |
| `cleanup_line_breaks` | on | Whitespace and ZWNJ between line breaks are cleaned; more than two line breaks become two | **done** (`CollapseLineBreaksRule`) |
| `cleanup_begin_and_end` | on | Whitespace, ZWNJ, direction marks and line breaks are trimmed from the start and end of the text and lines | **done** (`TrimTextRule`) |
| `fix_diacritics` | on | Removes ZWNJ and spaces before diacritics and repeated diacritics | **done** (`FixDiacriticsRule`) |
| `remove_diacritics` | off | Removes all diacritics | **done** (`RemoveDiacriticsRule`) |

## v0.2: punctuation, quotes and spacing

| Option | Default | What it does | Status |
| --- | --- | --- | --- |
| `fix_dashes` | on | `---` becomes an em dash, `--` an en dash | todo |
| `fix_three_dots` | on | Dots with spaces between them, or three dots, become an ellipsis | todo |
| `normalize_ellipsis` | on | Repeated ellipses become one; spacing around it is normalised | todo |
| `remove_spaces_before_ellipsis` | on | Removes spaces before an ellipsis | todo |
| `fix_english_quotes_pairs` | on | `“ ”` pairs become `« »` | todo |
| `fix_english_quotes` | on | Other English quote marks become Persian ones | todo |
| `fix_numeral_symbols` | on | Percent sign, decimal separator and thousands separator become the Persian forms | todo |
| `fix_punctuations` | on | `,` and `;` become `،` and `؛` | todo |
| `fix_question_mark` | on | `?` becomes `؟` | todo |
| `fix_spacing_for_braces_and_quotes` | on | Removes spaces inside brackets and quotes, collapses outside spaces | todo |
| `fix_spacing_for_punctuations` | on | Spacing before and after punctuation, time parts, number dots and marks | todo |
| `fix_misc_spacing` | on | Removes space before parentheses and before braces containing numbers | todo |
| `cleanup_extra_marks` | on | Repeated `!` or `?` become one; `?!` becomes `!?` | todo |
| `kashidas_as_parenthetic` | on | Kashidas used as parenthetic dashes become en dashes | todo |
| `cleanup_kashidas` | on | Kashida between numbers becomes an en dash; other kashidas are removed | todo |
| `normalize_dates` | on | Re-orders date parts with a slash delimiter | todo |

## v0.3: ZWNJ and hamzeh (high risk of over-correcting)

Keep these conservative and opt-in. Words such as میز (table), میوه (fruit) and
بیمار (patient) start with the same letters as the prefixes `mi*` and `bi*`,
so check how Virastar's source avoids false positives before porting, and add
an exceptions list and tests for every case.

| Option | Default | What it does | Status |
| --- | --- | --- | --- |
| `cleanup_rlm` | on | Right-to-left marks before Persian letters become ZWNJ | todo |
| `cleanup_zwnj` | on | Soft hyphens and angled dashes become ZWNJ; duplicate, stray and edge ZWNJ are removed (runs early and late in the pipeline) | todo |
| `fix_hamzeh` | on | Normalises hamzeh forms such as `هٔ` | todo |
| `fix_hamzeh_arabic` | off | Arabic `ة` becomes `هٔ` | todo |
| `fix_perfix_spacing` | on | ZWNJ between a word and the prefixes `mi*`, `nemi*`, `bi*` | todo |
| `fix_suffix_spacing` | on | ZWNJ between a word and suffixes such as `ha`, `haye`, `tar`, `tarin` | todo |
| `fix_suffix_misc` | on | `ه` followed by `ئ`/`ی` and `ی` becomes `ه‌ای` | todo |

## v0.4: markdown and preserved regions

| Option | Default | What it does | Status |
| --- | --- | --- | --- |
| `decode_htmlentities` | on | Numeric and selected named HTML entities become characters | todo |
| `markdown_normalize_braces` | on | `[text] (link)` becomes `[text](link)` and similar | todo |
| `markdown_normalize_lists` | on | Middle-dot bullets become dashes; extra blank lines between list items are removed | todo |
| `skip_markdown_ordered_lists_numbers_conversion` | off | Leaves the numbers of ordered markdown lists alone | todo |
| `preserve_frontmatter` | on | Leaves front matter untouched | todo |
| `preserve_code_blocks` | on | Leaves fenced code blocks untouched (master only) | todo |
| `preserve_inline_codes` | on | Leaves inline code untouched (master only) | todo |
| `preserve_HTML` | on | Leaves HTML tags untouched | todo |
| `preserve_comments` | on | Leaves HTML comments untouched | todo |
| `preserve_entities` | on | Leaves HTML entities untouched | todo |
| `preserve_URIs` | on | Leaves URIs untouched | todo |
| `preserve_nbsps` | on | Leaves no-break space entities untouched | todo |
| `preserve_brackets` | off | Leaves text inside `[]` untouched | todo |
| `preserve_braces` | off | Leaves text inside `{}` untouched | todo |

## Virastar's order of operations

Order matters. From `lib/virastar.js` on master, `cleanup()` applies things in
this order (some options appear more than once):

1. Preservers swap protected regions for placeholders.
2. `decode_htmlentities`, `preserve_entities`, `normalize_eol`
3. `fix_persian_glyphs`, `fix_misc_non_persian_chars`
4. `fix_dashes`, `fix_three_dots`, `normalize_ellipsis`, `remove_spaces_before_ellipsis`
5. `fix_english_quotes_pairs`, `fix_english_quotes`
6. `fix_hamzeh`, `fix_hamzeh_arabic`, `fix_suffix_spacing`, `cleanup_rlm`, `cleanup_zwnj`
7. `fix_arabic_numbers`
8. Per-word step: `fix_english_numbers`, `fix_numeral_symbols`, `fix_punctuations`, `fix_question_mark`
9. `normalize_dates`, `fix_perfix_spacing`, `fix_suffix_spacing`, `fix_suffix_misc`
10. `fix_spacing_for_braces_and_quotes`, `cleanup_extra_marks`, `fix_spacing_for_punctuations`
11. `kashidas_as_parenthetic`, `cleanup_kashidas`
12. `markdown_normalize_braces`, `markdown_normalize_lists`
13. `fix_spacing_for_braces_and_quotes` again, `fix_misc_spacing`
14. `remove_diacritics` or `fix_diacritics`
15. `cleanup_spacing`, `cleanup_zwnj` (late pass), `cleanup_line_breaks`
16. Placeholders are put back; `cleanup_begin_and_end` trims the text.

The list was read from the source and not every step was checked in detail, so
confirm the order for a rule when you port it.

## Differences from Virastar in the rules done so far

- **`CollapseSpacesRule`** differs from `cleanup_spacing` in three edge cases:
  a run of spaces at the very end of the text becomes one space (Virastar
  removes it), a run before a line break is kept whole (Virastar shortens
  it), and a spaces-only line is kept whole. Virastar's results come partly
  from a space it pads around the text and strips at the end. The
  whitespace-only-line part of `cleanup_spacing` belongs with
  `cleanup_line_breaks`.
- **`FixArabicLettersRule`** leaves U+06BE (heh doachashmee) alone, matching
  what Virastar's code does, although its README mentions replacing the
  Kurdish he and a commented-out line suggests U+06BE was meant to become `ه`.
  Decide whether to map it.
- **Whitespace-only text.** Virastar's `cleanup()` returns empty or
  whitespace-only text untouched (an early return in its source), whereas the
  rules here still apply to it: `NormalizeLineEndingsRule` converts `\r`, and
  `TrimTextRule` turns `'   '` into `''`. Decide whether `PersianCleaner`
  should copy that shortcut.
- **Padding.** Virastar adds one space on each side of the text before running
  its rules and strips it at the end, which is where some of its edge-case
  results come from. The rules here do not pad.
- **`FixDiacriticsRule`** removes every ZWNJ right before a diacritic, where
  Virastar removes one and leaves the rest to its `cleanup_zwnj` step. This
  keeps the rule idempotent on its own.
- **`TrimTextRule`** removes the indentation of every line, as Virastar does.
  That is wrong for indented code and nested Markdown lists, so the Markdown
  and preserve work in v0.4 should decide how to protect those regions.
- **`FixDigitsRule`** skips any word containing two or more consecutive Latin
  letters, hyphens or underscores, so `10--20`, `x-1` and `COVID-19` keep
  their English digits when this rule runs alone. In Virastar's full order
  `fix_dashes` runs earlier, so check what happens to `10--20` once that rule
  exists.
