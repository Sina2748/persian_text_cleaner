import 'package:flutter/material.dart';
import 'package:persian_text_cleaner_flutter/persian_text_cleaner_flutter.dart';

void main() => runApp(const ExampleApp());

/// Shows PersianTextInputFormatter in a TextField.
class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'persian_text_cleaner_flutter example',
      home: ExamplePage(),
    );
  }
}

/// A page with a text field and a switch for each option of the formatter.
class ExamplePage extends StatefulWidget {
  const ExamplePage({super.key});

  @override
  State<ExamplePage> createState() => _ExamplePageState();
}

class _ExamplePageState extends State<ExamplePage> {
  bool _fixLetters = true;
  bool _persianDigits = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PersianTextInputFormatter')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SwitchListTile(
              title: const Text('Fix Arabic kaf and yeh'),
              value: _fixLetters,
              onChanged: (value) => setState(() => _fixLetters = value),
            ),
            SwitchListTile(
              title: const Text('Persian digits'),
              value: _persianDigits,
              onChanged: (value) => setState(() => _persianDigits = value),
            ),
            const SizedBox(height: 16),
            TextField(
              textDirection: TextDirection.rtl,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Type here',
              ),
              inputFormatters: [
                PersianTextInputFormatter(
                  fixArabicLetters: _fixLetters,
                  persianDigits: _persianDigits,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
