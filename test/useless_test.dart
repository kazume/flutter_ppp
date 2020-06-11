import 'package:flutter_test/flutter_test.dart';
import 'package:pdf/widgets.dart';

void main() {
  test('useless #1', () async {
    LoremText loremText = LoremText();
    final paragraph = loremText.paragraph(50);

    print('loremText = $loremText');
    print('paragraph = $paragraph');
  });
}
