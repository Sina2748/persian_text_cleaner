import 'package:persian_text_cleaner/src/word_guard.dart';
import 'package:test/test.dart';

void main() {
  group('isProtectedWord', () {
    for (final word in <String>[
      'abc123',
      'COVID-19',
      'x-1',
      'a_b',
      '%5d',
      '%1\$s',
      '&#123;',
      'https://example.com?a=1',
    ]) {
      test('protects $word', () => expect(isProtectedWord(word), isTrue));
    }

    for (final word in <String>[
      'a1',
      'H2O',
      '\u0633\u0644\u0627\u0645',
      '12',
      '',
    ]) {
      test('does not protect $word',
          () => expect(isProtectedWord(word), isFalse));
    }
  });

  group('mapUnprotectedWords', () {
    test('transforms only unprotected words and keeps the whitespace', () {
      expect(
        mapUnprotectedWords('x  abc  y\n12', (word) => word.toUpperCase()),
        'X  abc  Y\n12',
      );
    });
  });
}
