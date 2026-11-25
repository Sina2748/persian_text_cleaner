/// A kind of text that `PersianCleaner` can protect, so that no cleaning rule
/// changes it.
///
/// These are Virastar's `preserve_*` options. Before the rules run, every
/// region of the chosen kinds is replaced by a placeholder, and afterwards it is
/// put back exactly as it was. Regions are always protected in the order of
/// the values below, whatever the order of the list passed to the cleaner.
enum PreservedRegion {
  /// Front matter: `---` at the very start of the text, up to the next line
  /// that ends in `---`.
  frontMatter,

  /// Fenced code blocks between triple backticks.
  codeBlocks,

  /// Inline code between single backticks, on one line.
  inlineCode,

  /// HTML tags such as `<b>` and `<a href="...">`.
  html,

  /// HTML comments, `<!-- ... -->`.
  htmlComments,

  /// Text inside square brackets, `[...]`, on one line.
  brackets,

  /// Text inside curly braces, `{...}`, on one line.
  braces,

  /// URIs such as `https://example.com/a?b=1`, and the target of a Markdown
  /// link, the part between `](` and `)`.
  ///
  /// Anything shaped like `word:text` counts as a URI, so `note:foo` is
  /// protected too.
  uris,

  /// The no-break space entities `&nbsp;` and `&#160;`.
  nbsps,

  /// HTML entities such as `&amp;` and `&#8212;`.
  entities;

  /// The regions Virastar protects by default: everything except [brackets]
  /// and [braces].
  static const List<PreservedRegion> defaults = [
    frontMatter,
    codeBlocks,
    inlineCode,
    html,
    htmlComments,
    uris,
    nbsps,
    entities,
  ];
}
