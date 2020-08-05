import 'package:flutter_test/flutter_test.dart';
import 'package:ppp/ui/common/value_holder.dart';

void main() {
  test('RowValueHolder', () async {
    final valueHolder = RowValueHolder(
      label: 'newLabel',
      values: ['0', '1', '2', '3'],
    );
    print(valueHolder.toString());
    valueHolder.addListener(() => print(valueHolder.toString()));
    valueHolder.setLabel('anotherLabel');
    valueHolder.values = ['5', '6'];
  });

  /*test('TableValueHolder', () async {
    print('TableValueHolder with 1 row and 2 columns:');
    final tableValueHolder = TableValueHolder(rows: 1, columns: 2);
    tableValueHolder.printContent();
    print('TableValueHolder with 3 columns:');
    tableValueHolder.reset(columns: 3);
    tableValueHolder.printContent();
    tableValueHolder.reset(
      label: 'X axis',
      seriesLabels: ['series title 0', 'series title 1'],
      xLabels: [
        'x-label 0',
        'x-label 1',
        'x-label 2',
        'x-label 3',
      ],
      values: [
        ['value 00', 'value 01'],
        ['value 10', 'value 11'],
        ['value 20', 'value 21'],
        ['value 30', 'value 31'],
      ],
    );
    tableValueHolder.printContent();
    tableValueHolder.setValueAt(1, 1, 'newValue');
    tableValueHolder.printContent();
    tableValueHolder.removeSeriesAt(2);
    tableValueHolder.printContent();
    tableValueHolder.removeRowAt(2);
    tableValueHolder.printContent();
    tableValueHolder.reset(rows: 1, columns: 1);
    tableValueHolder.printContent();
    tableValueHolder.addAll([['SINGLE VALUE']]);
    tableValueHolder.printContent();
  });*/
}
