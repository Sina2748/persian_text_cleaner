import 'package:persian_text_cleaner/persian_text_cleaner.dart';
import 'package:test/test.dart';

class _Append extends CleaningRule {
  const _Append(this.suffix);

  final String suffix;

  @override
  String apply(String input) => '$input$suffix';
}

void main() {
  group('PersianCleaner', () {
    test('returns the input unchanged when there are no rules', () {
      const cleaner = PersianCleaner([]);
      expect(cleaner.clean('سلام'), 'سلام');
    });

    test('applies rules in the order given', () {
      const cleaner = PersianCleaner([_Append('a'), _Append('b')]);
      expect(cleaner.clean('x'), 'xab');
    });
  });
}
