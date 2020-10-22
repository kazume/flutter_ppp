import 'package:flutter_test/flutter_test.dart';
import 'package:ppp/ui/extensions.dart';

void main() {
  test('toPercentage()', () async {
    String numberString = '0.235161';
    String numberToPercentageRounded = numberString.toPercentage();
    String numberToPercentageTwoDigits = numberString.toPercentage(
      fractionDigits: 2,
    );
    String numberToPercentageNoSign = numberString.toPercentage(
      showPercentage: false,
    );
    expect(numberToPercentageRounded, '24 %');
    expect(numberToPercentageTwoDigits, '23.52 %');
    expect(numberToPercentageNoSign, '24');
  });

  test('fromPercentage() - rounded', () async {
    String percentageString = '12.23 %';
    expect(percentageString.fromPercentage(round: true), '0.12');
  });

  test('fromPercentage() - not rounded', () async {
    String percentageString = '12.23 %';
    expect(percentageString.fromPercentage(), '0.1223');
  });

  test('fromPercentage() - comma', () async {
    String commaPercentageString = '12,3 %';
    expect(commaPercentageString.fromPercentage(), '0.123');
  });

  test('dropDecimals()', () async {
    String numberString = '12.53';
    expect(numberString.dropDecimals(), '13');
  });
}
