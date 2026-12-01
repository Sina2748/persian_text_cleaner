import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:persian_text_cleaner_flutter_example/main.dart';

void main() {
  testWidgets('formatter converts Arabic letters and digits', (tester) async {
    await tester.pumpWidget(const ExampleApp());

    await tester.enterText(find.byType(TextField), '\u0643\u064A 1');

    expect(find.text('\u06A9\u06CC \u06F1'), findsOneWidget);
  });
}
