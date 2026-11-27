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
| `fix_persian_glyphs` | on | Presentation-form glyphs become standard letters | **done** (`FixPersianGlyphsRule`) |
| `cleanup_line_breaks` | on | Whitespace and ZWNJ between line breaks are cleaned; more than two line breaks become two | **done** (`CollapseLineBreaksRule`) |
| `cleanup_begin_and_end` | on | Whitespace, ZWNJ, direction marks and line breaks are trimmed from the start and end of the text and lines | **done** (`TrimTextRule`) |
| `fix_diacritics` | on | Removes ZWNJ and spaces before diacritics and repeated diacritics | **done** (`FixDiacriticsRule`) |
| `remove_diacritics` | off | Removes all diacritics | **done** (`RemoveDiacriticsRule`) |

## v0.2: punctuation, quotes and spacing

| Option | Default | What it does | Status |
| --- | --- | --- | --- |
| `fix_dashes` | on | `---` becomes an em dash, `--` an en dash | **done** (`FixDashesRule`) |
| `fix_three_dots` | on | Dots with spaces between them, or three dots, become an ellipsis | **done** (`FixThreeDotsRule`) |
| `normalize_ellipsis` | on | Repeated ellipses become one; spacing around it is normalised | **done** (`NormalizeEllipsisRule`) |
| `remove_spaces_before_ellipsis` | on | Removes spaces before an ellipsis | **done** (`RemoveSpacesBeforeEllipsisRule`) |
| `fix_english_quotes_pairs` | on | `“ ”` pairs become `« »` | **done** (`FixEnglishQuotesPairsRule`) |
| `fix_english_quotes` | on | Other English quote marks become Persian ones | **done** (`FixEnglishQuotesRule`) |
| `fix_numeral_symbols` | on | Percent sign, decimal separator and thousands separator become the Persian forms | **done** (`FixNumeralSymbolsRule`) |
| `fix_punctuations` | on | `,` and `;` become `،` and `؛` | **done** (`FixPunctuationRule`) |
| `fix_question_mark` | on | `?` becomes `؟` | **done** (`FixQuestionMarkRule`) |
| `fix_spacing_for_braces_and_quotes` | on | Removes spaces inside brackets and quotes, collapses outside spaces | **done** (`FixBracesSpacingRule` and `FixBracesSpacingInsideRule`, which Virastar runs at two points) |
| `fix_spacing_for_punctuations` | on | Spacing before and after punctuation, time parts, number dots and marks | **done** (`FixPunctuationSpacingRule`) |
| `fix_misc_spacing` | on | Removes space before parentheses and before braces containing numbers | **done** (`FixMiscSpacingRule`) |
| `cleanup_extra_marks` | on | Repeated `!` or `?` become one; `?!` becomes `!?` | **done** (`CleanupExtraMarksRule`) |
| `kashidas_as_parenthetic` | on | Kashidas used as parenthetic dashes become en dashes | **done** (`KashidasAsParentheticRule`) |
| `cleanup_kashidas` | on | Kashida between numbers becomes an en dash; other kashidas are removed | **done** (`CleanupKashidasRule`) |
| `normalize_dates` | on | Re-orders date parts with a slash delimiter | **done** (`NormalizeDatesRule`) |

## v0.3: ZWNJ and hamzeh

I expected the prefix rule to turn میز (table) into می‌ز, but Virastar's
prefix rule only acts on a whole-word prefix followed by one space
(`می رود`), so میز is safe. The hazards are the ones in Virastar's own
comments: a separate word that is spelled like a prefix or suffix (the month
`می`, `تر` meaning wet, `ام` as a word) is joined to its neighbour. These
rules are separate classes so they can be left out of the list.

| Option | Default | What it does | Status |
| --- | --- | --- | --- |
| `cleanup_rlm` | on | Right-to-left marks before Persian letters become ZWNJ | **done** (`CleanupRlmRule`) |
| `cleanup_zwnj` | on | Soft hyphens and angled dashes become ZWNJ; duplicate, stray and edge ZWNJ are removed (runs early and late in the pipeline) | **done** (`CleanupZwnjRule` and `CleanupZwnjLateRule`, which Virastar runs early and late) |
| `fix_hamzeh` | on | Normalises hamzeh forms such as `هٔ` | **done** (`FixHamzehRule`) |
| `fix_hamzeh_arabic` | off | Arabic `ة` becomes `هٔ` | **done** (`FixHamzehRule(arabicTehMarbuta: true)`) |
| `fix_perfix_spacing` | on | ZWNJ between a word and the prefixes `mi*`, `nemi*`, `bi*` | **done** (`FixPrefixSpacingRule`) |
| `fix_suffix_spacing` | on | ZWNJ between a word and suffixes such as `ha`, `haye`, `tar`, `tarin` | **done** (`FixSuffixSpacingRule`, plus `FixHamzehRule(style: HamzehStyle.zwnjYeh)` for the hamzeh part) |
| `fix_suffix_misc` | on | `ه` followed by `ئ`/`ی` and `ی` becomes `ه‌ای` | **done** (`FixSuffixMiscRule`) |

## v0.4: markdown and preserved regions

| Option | Default | What it does | Status |
| --- | --- | --- | --- |
| `decode_htmlentities` | on | Numeric and selected named HTML entities become characters | **done** (`DecodeHtmlEntitiesRule`, and `PersianCleaner(decodeHtmlEntities: true)` to keep the others) |
| `markdown_normalize_braces` | on | `[text] (link)` becomes `[text](link)` and similar | **done** (`NormalizeMarkdownBracesRule`) |
| `markdown_normalize_lists` | on | Middle-dot bullets become dashes; extra blank lines between list items are removed | **done** (`NormalizeMarkdownListsRule`) |
| `skip_markdown_ordered_lists_numbers_conversion` | off | Leaves the numbers of ordered markdown lists alone | **done** (`FixDigitsRule(skipOrderedListNumbers: true)`) |
| `preserve_frontmatter` | on | Leaves front matter untouched | **done** (`PreservedRegion.frontMatter`) |
| `preserve_code_blocks` | on | Leaves fenced code blocks untouched (master only) | **done** (`PreservedRegion.codeBlocks`) |
| `preserve_inline_codes` | on | Leaves inline code untouched (master only) | **done** (`PreservedRegion.inlineCode`) |
| `preserve_HTML` | on | Leaves HTML tags untouched | **done** (`PreservedRegion.html`) |
| `preserve_comments` | on | Leaves HTML comments untouched | **done** (`PreservedRegion.htmlComments`) |
| `preserve_entities` | on | Leaves HTML entities untouched | **done** (`PreservedRegion.entities`) |
| `preserve_URIs` | on | Leaves URIs untouched | **done** (`PreservedRegion.uris`) |
| `preserve_nbsps` | on | Leaves no-break space entities untouched | **done** (`PreservedRegion.nbsps`) |
| `preserve_brackets` | off | Leaves text inside `[]` untouched | **done** (`PreservedRegion.brackets`) |
| `preserve_braces` | off | Leaves text inside `{}` untouched | **done** (`PreservedRegion.braces`) |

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

## Status

Every option of Virastar (GitHub master, 47 options) now has a counterpart here.
The rules below are listed by the release they were planned for.

## Preserved regions

`PersianCleaner(rules, preserve: [...])` protects regions of the text while the
rules run, in the way Virastar's `preserve_*` options do. The values are in
`PreservedRegion`, and `PreservedRegion.defaults` is the set Virastar protects
by default (everything except `brackets` and `braces`).

How it differs from Virastar:

- **Placeholders.** Virastar swaps a region for a space-padded word such as
  `__URI__PRESERVER__` and gives some of its rules special cases for it. Here a
  region becomes a short placeholder written with private-use characters that
  no rule touches, picked so that they do not occur in the text itself, and
  there is no padding. The whitespace around a region is real whitespace that
  the rules handle as usual, and the region is put back exactly as it was.
- **Markdown link targets.** Virastar trims the spaces inside `](  url  )`
  when it puts the target back; here the target is restored untouched.
- **Code blocks.** Only the fenced block is protected, not the whitespace in
  front of it, so line-based rules still see the line break before it.
- **Order.** Regions are protected in the order of the `PreservedRegion` values,
  not in the order of the list passed in, and entity decoding happens after
  `nbsps` and before `entities`, as in Virastar.
- **Everything is a hazard if it matches too much.** A URI is anything shaped
  like `scheme:rest`, so `note:foo` is protected. `inlineCode` and the
  `brackets` and `braces` regions work within one line.
- **Edge spaces.** Virastar sometimes leaves a trailing space next to a
  protected region (for example after `کد:` before a code block); this package
  does not.

## Beyond Virastar

These have no Virastar option to compare with; their tests are written from
their descriptions.

- **`PersianCleaner.standard`** is the whole list of rules above in Virastar's
  order, with `PreservedRegion.defaults` and `decodeHtmlEntities`. Its tests
  are the whole-cleaner cases that were checked against Virastar.
- **`FoldForSearchRule`** and **`PersianCleaner.search`** fold spelling variants
  together for comparison: diacritics, kashidas, ZWNJ and direction marks are
  removed; teh marbuta and heh with hamza become heh; آ أ إ ٱ become ا;
  digits become English digits. `PersianCleaner.search` first converts shaped
  glyphs and Arabic kaf and yeh.
- **`persianSearchKey(text, {ignoreSpaces})`** applies `PersianCleaner.search`,
  lower-cases, and collapses whitespace (or removes it with `ignoreSpaces`).
  Compare the key of the query with the key of the text.

What the search folding does not do: it does not split words, stem them, or
treat the colloquial and written forms of a word (`میخوام` and `می‌خواهم`) as
the same. Those would need a tokenizer and word lists.

## Known limitations

- **Spacing rules and protected text.** `FixPunctuationSpacingRule` has no
  guard for URLs, file names or format strings (Virastar relies on its
  preserved regions for URLs), so `file.txt` becomes `file. txt` and `%.2f`
  becomes `%. 2f`. Leave it out for such text until the v0.4 preservers exist.
- **Double spaces before a prefix or suffix.** The prefix and suffix rules need
  exactly one space, and spaces are collapsed later, so `کتاب  ها` (two spaces)
  is only joined on a second pass. Virastar has the same order.
- **A prefix before a digit.** `ماه می ۲۰۲۰` becomes `ماه می‌۲۰۲۰` on the first
  pass and loses the ZWNJ on the second, because the ZWNJ cleanup removes a
  ZWNJ before a digit.
- **Not idempotent on a few inputs**, inherited from Virastar's order of
  operations: a number with a space after the dot (`1. 5`, `3. 5`) becomes
  `۱.۵` on the first pass and `۱٫۵` on the second, because the spacing rule
  runs after the numeral rule; and a format string such as `%.2f` is split by
  the spacing rule, so its digit is converted only on the next pass. These
  inputs are left out of the idempotence test.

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
  their English digits when this rule runs alone. In the full order
  `FixDashesRule` runs first, so `10--20` becomes `10–20` and its digits are
  converted (the pipeline test covers this).
- **`FixBracesSpacingRule`** and **`FixPunctuationSpacingRule`** add no space
  at the start or end of a line or the text, and leave no space after a mark
  at the end of a line. Virastar leaves a space or two there, because it adds
  the space and trims only the ends of the whole text; so its output can have
  trailing spaces before a line break. The tests compare with Virastar after
  trimming the spaces at the edges of each line.
- **The brace rules come as two rules** because Virastar applies its single
  option at two points: the outside pass before punctuation spacing, and the
  inside pass after it, to remove spaces the punctuation step put back.
- **`FixPunctuationSpacingRule`** does not skip text between `__` markers
  (those are Virastar's placeholders for preserved regions), and treats the end
  of the text as whitespace in the domain-ending step.
- **`FixPersianGlyphsRule`** differs from Virastar in two ways, both fixes. Its
  table maps the forms of alef with madda, hamza above and hamza below, and of
  waw with hamza (U+FE81 to U+FE88), to the isolated presentation form itself,
  so they never become ordinary letters; here they become آ أ إ and ؤ. And it
  has no entry at all for eight single-letter forms (isolated hamza U+FE80 and
  alef U+FE8D, both teh marbuta forms U+FE93 and U+FE94, and the isolated
  lam-alef ligatures U+FEF5, U+FEF7, U+FEF9 and U+FEFB), which are added here.
  The 375 or so ligature glyphs of two and three letters (for example U+FC05)
  are not handled by either. The initial form of heh becomes a ZWNJ and heh,
  and the final forms of yeh become yeh and a ZWNJ (Virastar's visual-ZWNJ
  reading), so run `CleanupZwnjRule` after it; the whole-cleaner tests include
  such a word.
- **`DecodeHtmlEntitiesRule`** decodes a number above U+FFFF to the right
  character; Virastar truncates it to a wrong one. A number above U+10FFFF is
  left alone.
- **`NormalizeMarkdownBracesRule`** keeps the space after a Markdown image;
  Virastar removes it and so glues the next word to the image.
- **`NormalizeMarkdownListsRule`** and **`FixDigitsRule(skipOrderedListNumbers: true)`**
  treat the first line of the text as the start of a line. Virastar's padding
  space stops it from recognising a list item or an ordered-list number there.
- **Code blocks and inline code** in the npm release 0.22.1 of Virastar are not
  protected at all (those two options exist only in GitHub master), so the
  tests for them use GitHub master as the reference.
- **`CleanupRlmRule`** replaces every right-to-left mark in a run; Virastar
  replaces only the first, which needs a second pass.
- **`FixHamzehRule`** converts U+06C3 to teh marbuta, as GitHub master does,
  but the npm release 0.22.1 does not; the test for that input says so. It
  folds Virastar's two hamzeh behaviours into a `HamzehStyle` option: the
  hamza-above form (when `fix_hamzeh` is on) and the heh, ZWNJ, yeh form (when
  it is off and `fix_suffix_spacing` is on).
- **End of the text.** Several Virastar patterns need whitespace or a
  punctuation mark after the match, and its padding space satisfies that at the
  end of the text. The rules here accept the end of the text explicitly.
- **`NormalizeEllipsisRule`** applies to every ellipsis; Virastar fixes only
  the first one in the text (a regular expression without the global flag).
  It also leaves no space after an ellipsis that ends the text or a line.
  Closing punctuation after an ellipsis still gets a space, which the spacing
  rules (still to do) remove, as in Virastar.
- **`CleanupExtraMarksRule`** repeats its steps until the text stops changing.
  Virastar needs several passes for alternating marks such as `!?!?`.
- **`KashidasAsParentheticRule`** and **`CleanupKashidasRule`** treat the start
  and the end of the text like whitespace, because Virastar's padding space
  gives it the same effect.
- **`FixEnglishQuotesRule`** is a faithful port, including its hazard with
  English apostrophes (`it's a dog's life` is changed). Leave it out when the
  text contains English prose.
- **`FixNumeralSymbolsRule`** cannot handle a space between a digit and `%`,
  because it works word by word, as Virastar does.