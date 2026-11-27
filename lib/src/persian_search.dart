import 'persian_cleaner.dart';

final RegExp _whitespace = RegExp(r'\s+');

/// Returns a key for comparing Persian text regardless of how it is spelled.
///
/// Two texts that differ only in Arabic or Persian kaf and yeh, shaped
/// presentation forms, diacritics, kashidas, ZWNJs, alef variants (آ and ا),
/// teh marbuta, digit style or letter case give the same key. For a search,
/// compute the key of the query and of the text, and check whether one
/// contains the other:
///
/// ```dart
/// final matches = persianSearchKey(title).contains(persianSearchKey(query));
/// ```
///
/// Runs of whitespace become one space and the ends are trimmed. With
/// [ignoreSpaces], all whitespace is removed, so that کتاب ها, کتاب‌ها and کتابها
/// are the same too, at the price of letting a query match across word
/// boundaries.
///
/// The key is for comparing only; it is not a nicer spelling of the text. Use
/// `PersianCleaner.standard` for that.
String persianSearchKey(String text, {bool ignoreSpaces = false}) {
  final folded = PersianCleaner.search.clean(text).toLowerCase();
  final words = folded.split(_whitespace).where((word) => word.isNotEmpty);
  return words.join(ignoreSpaces ? '' : ' ');
}
