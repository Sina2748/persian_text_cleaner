// Persian and Arabic letters are written as \u escapes: they often look
// identical on screen.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:persian_text_cleaner_flutter/persian_text_cleaner_flutter.dart';

TextEditingValue _value(
  String text, {
  TextSelection? selection,
  TextRange composing = TextRange.empty,
}) {
  return TextEditingValue(
    text: text,
    selection: selection ?? TextSelection.collapsed(offset: text.length),
    composing: composing,
  );
}

void main() {
  const arabicKafYeh = '\u0643\u064A'; // ك ي
  const persianKafYeh = '\u06A9\u06CC'; // ک ی

  group('PersianTextInputFormatter', () {
    test('turns Arabic kaf and yeh into the Persian letters', () {
      const formatter = PersianTextInputFormatter();
      final result = formatter.formatEditUpdate(
        TextEditingValue.empty,
        _value(arabicKafYeh),
      );
      expect(result.text, persianKafYeh);
    });

    test('turns English and Arabic-Indic digits into Persian digits', () {
      const formatter = PersianTextInputFormatter();
      final result = formatter.formatEditUpdate(
        TextEditingValue.empty,
        _value('12 \u0663\u0664'), // 12 ٣٤
      );
      expect(result.text, '\u06F1\u06F2 \u06F3\u06F4'); // ۱۲ ۳۴
    });

    test('converts digits inside English words too', () {
      const formatter = PersianTextInputFormatter();
      expect(formatter.convert('abc123'), 'abc\u06F1\u06F2\u06F3');
    });

    test('keeps the cursor where it was', () {
      const formatter = PersianTextInputFormatter();
      final result = formatter.formatEditUpdate(
        TextEditingValue.empty,
        _value(arabicKafYeh,
            selection: const TextSelection.collapsed(offset: 1)),
      );
      expect(result.selection, const TextSelection.collapsed(offset: 1));
    });

    test('keeps a selected range and the composing region', () {
      const formatter = PersianTextInputFormatter();
      final result = formatter.formatEditUpdate(
        TextEditingValue.empty,
        _value(
          arabicKafYeh,
          selection: const TextSelection(baseOffset: 0, extentOffset: 2),
          composing: const TextRange(start: 0, end: 2),
        ),
      );
      expect(result.selection,
          const TextSelection(baseOffset: 0, extentOffset: 2));
      expect(result.composing, const TextRange(start: 0, end: 2));
    });

    test('returns the same value when there is nothing to change', () {
      const formatter = PersianTextInputFormatter();
      final value = _value('\u0633\u0644\u0627\u0645 abc'); // سلام abc
      final result = formatter.formatEditUpdate(TextEditingValue.empty, value);
      expect(identical(result, value), isTrue);
    });

    test('never changes the length of the text', () {
      const formatter = PersianTextInputFormatter();
      const text = 'a\u0661\u0662\u0663\u0643\u064A\u{1F600}\u06C1 12';
      expect(formatter.convert(text).length, text.length);
    });

    test('each switch can be turned off', () {
      const lettersOnly = PersianTextInputFormatter(persianDigits: false);
      expect(lettersOnly.convert('$arabicKafYeh 1'), '$persianKafYeh 1');

      const digitsOnly = PersianTextInputFormatter(fixArabicLetters: false);
      expect(digitsOnly.convert('$arabicKafYeh 1'), '$arabicKafYeh \u06F1');

      const neither = PersianTextInputFormatter(
        fixArabicLetters: false,
        persianDigits: false,
      );
      expect(neither.convert('$arabicKafYeh 1'), '$arabicKafYeh 1');
    });

    testWidgets('works in a TextField', (tester) async {
      final controller = TextEditingController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TextField(
              controller: controller,
              inputFormatters: const [PersianTextInputFormatter()],
            ),
          ),
        ),
      );

      await tester.enterText(find.byType(TextField), '$arabicKafYeh 1');
      expect(controller.text, '$persianKafYeh \u06F1');
    });
  });
}
