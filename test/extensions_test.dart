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

  test('removeThousandSeparatorSpaces()', () async {
    String numberString = '12 000 000';
    expect(numberString.removeThousandSeparatorSpaces(), '12000000');
  });

  test('addThousandSeparatorSpaces()', () async {
    String numberString = '1';
    expect(numberString.addThousandSeparatorSpaces(), '1');
    numberString = '22';
    expect(numberString.addThousandSeparatorSpaces(), '22');
    numberString = '333';
    expect(numberString.addThousandSeparatorSpaces(), '333');
    numberString = '4444';
    expect(numberString.addThousandSeparatorSpaces(), '4 444');
    numberString = '55555';
    expect(numberString.addThousandSeparatorSpaces(), '55 555');
    numberString = '666666';
    expect(numberString.addThousandSeparatorSpaces(), '666 666');
    numberString = '7777777';
    expect(numberString.addThousandSeparatorSpaces(), '7 777 777');
    numberString = '88888888';
    expect(numberString.addThousandSeparatorSpaces(), '88 888 888');
    numberString = '999999999';
    expect(numberString.addThousandSeparatorSpaces(), '999 999 999');
    numberString = '1000000';
    expect(numberString.addThousandSeparatorSpaces(), '1 000 000');
  });
}
