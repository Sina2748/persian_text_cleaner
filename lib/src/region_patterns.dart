import 'placeholders.dart';
import 'preserved_region.dart';

/// One regular expression that finds text to protect.
class RegionPattern {
  /// Creates a pattern.
  ///
  /// By default the whole match is protected. Give [replacement] to protect
  /// only part of it: it receives the match and the store, and returns the text
  /// that takes the place of the match, with the protected part swapped for a
  /// placeholder from [PlaceholderStore.hide].
  RegionPattern(this.regExp, {this.replacement});

  /// The expression to look for.
  final RegExp regExp;

  /// What to put in place of a match, or `null` to protect the whole match.
  final String Function(Match match, PlaceholderStore store)? replacement;

  /// Replaces what this pattern finds in [text] with placeholders from [store].
  String hide(String text, PlaceholderStore store) {
    final custom = replacement;
    return text.replaceAllMapped(regExp, (match) {
      return custom == null ? store.hide(match[0]!) : custom(match, store);
    });
  }
}

// Protects the fenced block but not the whitespace in front of it.
String _hideCodeBlock(Match match, PlaceholderStore store) =>
    '${match[1]}${store.hide(match[2]!)}';

// Protects the target of a Markdown link, keeping `](` and `)` visible. An
// empty target is left alone.
String _hideLinkTarget(Match match, PlaceholderStore store) {
  final target = match[1]!;
  return target.isEmpty ? match[0]! : '](${store.hide(target)})';
}

// RFC 3986 URI, as used by Virastar.
final RegExp _uri = RegExp(
  r'''([A-Za-z][A-Za-z0-9+\-.]*):(?:(//)(?:((?:[A-Za-z0-9\-._~!$&'()*+,;=:]|%[0-9A-Fa-f]{2})*)@)?((?:\[(?:(?:(?:(?:[0-9A-Fa-f]{1,4}:){6}|::(?:[0-9A-Fa-f]{1,4}:){5}|(?:[0-9A-Fa-f]{1,4})?::(?:[0-9A-Fa-f]{1,4}:){4}|(?:(?:[0-9A-Fa-f]{1,4}:){0,1}[0-9A-Fa-f]{1,4})?::(?:[0-9A-Fa-f]{1,4}:){3}|(?:(?:[0-9A-Fa-f]{1,4}:){0,2}[0-9A-Fa-f]{1,4})?::(?:[0-9A-Fa-f]{1,4}:){2}|(?:(?:[0-9A-Fa-f]{1,4}:){0,3}[0-9A-Fa-f]{1,4})?::[0-9A-Fa-f]{1,4}:|(?:(?:[0-9A-Fa-f]{1,4}:){0,4}[0-9A-Fa-f]{1,4})?::)(?:[0-9A-Fa-f]{1,4}:[0-9A-Fa-f]{1,4}|(?:(?:25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\.){3}(?:25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?))|(?:(?:[0-9A-Fa-f]{1,4}:){0,5}[0-9A-Fa-f]{1,4})?::[0-9A-Fa-f]{1,4}|(?:(?:[0-9A-Fa-f]{1,4}:){0,6}[0-9A-Fa-f]{1,4})?::)|[Vv][0-9A-Fa-f]+\.[A-Za-z0-9\-._~!$&'()*+,;=:]+)\]|(?:(?:25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\.){3}(?:25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)|(?:[A-Za-z0-9\-._~!$&'()*+,;=]|%[0-9A-Fa-f]{2})*))(?::([0-9]*))?((?:/(?:[A-Za-z0-9\-._~!$&'()*+,;=:@]|%[0-9A-Fa-f]{2})*)*)|/((?:(?:[A-Za-z0-9\-._~!$&'()*+,;=:@]|%[0-9A-Fa-f]{2})+(?:/(?:[A-Za-z0-9\-._~!$&'()*+,;=:@]|%[0-9A-Fa-f]{2})*)*)?)|((?:[A-Za-z0-9\-._~!$&'()*+,;=:@]|%[0-9A-Fa-f]{2})+(?:/(?:[A-Za-z0-9\-._~!$&'()*+,;=:@]|%[0-9A-Fa-f]{2})*)*)|)(?:\?((?:[A-Za-z0-9\-._~!$&'()*+,;=:@/?]|%[0-9A-Fa-f]{2})*))?(?:\#((?:[A-Za-z0-9\-._~!$&'()*+,;=:@/?]|%[0-9A-Fa-f]{2})*))?''',
);

/// The patterns of each kind of region, in the order they are tried.
final Map<PreservedRegion, List<RegionPattern>> regionPatterns = {
  PreservedRegion.frontMatter: [
    RegionPattern(RegExp(r'^---[\s\S]*?---\n')),
  ],
  PreservedRegion.codeBlocks: [
    RegionPattern(
      RegExp(r'(^|\s)(```[\s\S]*?```)'),
      replacement: _hideCodeBlock,
    ),
  ],
  PreservedRegion.inlineCode: [
    RegionPattern(RegExp(r'`.*?`')),
  ],
  PreservedRegion.html: [
    RegionPattern(RegExp(r'</?[a-z][^>]*?>', caseSensitive: false)),
  ],
  PreservedRegion.htmlComments: [
    RegionPattern(RegExp(r'<!--[\s\S]*?-->')),
  ],
  PreservedRegion.brackets: [
    RegionPattern(RegExp(r'\[.*?\]')),
  ],
  PreservedRegion.braces: [
    RegionPattern(RegExp(r'\{.*?\}')),
  ],
  PreservedRegion.uris: [
    RegionPattern(RegExp(r'\]\((.*?)\)'), replacement: _hideLinkTarget),
    RegionPattern(_uri),
  ],
  PreservedRegion.nbsps: [
    RegionPattern(RegExp(r'&nbsp;|&#160;', caseSensitive: false)),
  ],
  PreservedRegion.entities: [
    RegionPattern(RegExp(r'&(#?[^;\W]+;?)')),
  ],
};
