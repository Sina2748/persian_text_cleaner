import 'package:persian_text_cleaner/persian_text_cleaner.dart';

void main() {
  // No cleaning rules exist yet, so this prints the text unchanged.
  const cleaner = PersianCleaner([]);
  print(cleaner.clean('فارسي را كمی درست تر می نويسيم'));
}
