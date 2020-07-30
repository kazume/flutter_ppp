import 'package:flutter_test/flutter_test.dart';
import 'package:ppp/ui/common/value_holder.dart';

void main() {
  test('TableValueHolder', () async {
    print('TableValueHolder with 1 row and 2 columns:');
    final tableValueHolder = TableValueHolder(rows: 1, columns: 2);
    tableValueHolder.printContent();
    print('TableValueHolder with 3 columns:');
    tableValueHolder.reset(columns: 3);
    tableValueHolder.printContent();
    tableValueHolder.reset(
      newHeader: ['X axis', 'series title 1', 'series title 2'],
      newValues: [
        ['x-label 1', 'value 11', 'value 12'],
        ['x-label 2', 'value 21', 'value 22'],
        ['x-label 3', 'value 31', 'value 32'],
        ['x-label 4', 'value 41', 'value 42'],
      ],
    );
    print('numberOfRows = ${tableValueHolder.numberOfRows}');
    print('numberOfColumns = ${tableValueHolder.numberOfColumns}');
    tableValueHolder.printContent();
    tableValueHolder.setValueAt(1, 1, 'newValue');
    tableValueHolder.printContent();
    tableValueHolder.removeColumnAt(2);
    tableValueHolder.printContent();
    tableValueHolder.removeRowAt(2);
    tableValueHolder.printContent();
  });
}
