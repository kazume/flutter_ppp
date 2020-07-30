import 'package:flutter/material.dart';

class ValueHolder with ChangeNotifier {
  final List<String> values = List<String>();

  ValueHolder({List<String> initialValues}) {
    if (initialValues != null && initialValues.isNotEmpty) {
      values.addAll(initialValues);
    }
  }

  void setValue(String value, {int index = -1}) {
    if (index == -1) {
      index = values.length;
    }
    while (index >= values.length) {
      print('adding value');
      values.add('');
    }
    values[index] = value;
    notifyListeners();
  }

  void removeValue(int index) {
    values.removeAt(index);
    notifyListeners();
  }

  bool isEmpty() {
    if (values == null || values.isEmpty) return true;
    bool returnValue = true;
    values.forEach((value) {
      if (value != null && value != '') {
        returnValue = false;
      }
    });
    return returnValue;
  }

  void printContent() {
    final sb = StringBuffer('ValueHolder: ');
    values.asMap().forEach((index, value) {
      sb.write(value);
      if (index < values.length - 1) {
        sb.write(' | ');
      }
    });
    print(sb.toString());
  }
}

class TableValueHolder with ChangeNotifier {
  final _header = List<String>();
  final _rows = List<List<String>>();
  
  TableValueHolder({int rows = 0, int columns = 0}) {
    reset(rows: rows, columns: columns);
    notifyListeners();
  }

  int get numberOfRows => _rows.length;

  int get numberOfColumns => _rows.first.length;

  List<List<String>> get rows => _rows;

  void clearRows() {
    _rows.clear();
    notifyListeners();
  }

  void clearAll() {
    _rows.clear();
    _header.clear();
    notifyListeners();
  }

  void reset({
    int rows = 0,
    int columns = 0,
    List<String> newHeader,
    List<List<String>> newValues,
  }) {
    _header.clear();
    if (newHeader != null) {
      _header.addAll(newHeader);
    } else {
      for (int k = 0; k < columns; k++) {
        _header.add('headerLabel');
      }
    }
    _rows.clear();
    if (newValues != null) {
      _rows.addAll(newValues);
    } else {
      for (int i = 0; i < rows; i++) {
        _rows.add(List<String>());
        for (int j = 0; j < columns; j++) {
          _rows[i].add('*');
        }
      }
    }
    notifyListeners();
  }

  String getValueAt(int columnIndex, int rowIndex) {
    String returnValue;
    try {
      returnValue = _rows[columnIndex][rowIndex];
    } on Exception catch (e) {
      print(e.toString());
    }
    return returnValue;
  }

  List<String> getRowAt(int rowIndex) {
    return _rows[rowIndex];
  }

  set header(List<String> header) {
    _header.clear();
    _header.addAll(header);
    notifyListeners();
  }

  List<String> get header => _header;

  void setValueAt(int rowIndex, int columnIndex, String value) {
    debugPrint('setting value $value on ($rowIndex, $columnIndex)');
    if (rowIndex < numberOfRows && columnIndex < numberOfColumns) {
      rows[rowIndex][columnIndex] = value;
    } else {
      debugPrint('out of bounds');
    }
    notifyListeners();
  }

  void addRow(List<String> row) {
    _rows.add(row);
    notifyListeners();
  }

  void addAll(List<List<String>> table) {
    if (table == null) return;
    bool isTableValid = true;
    final numberOfColumns = table.first.length;
    table.forEach((list) {
      if (list.length != numberOfColumns) {
        isTableValid = false;
      }
    });
    if (isTableValid) {
      _rows.addAll(table);
    } else {
      debugPrint('table is not valid');
    }
    notifyListeners();
  }

  void removeColumnAt(int columnIndex) {
    if (columnIndex < numberOfColumns) {
      rows.forEach((row) {
        row.removeAt(columnIndex);
      });
    } else {
      debugPrint('out of bounds');
    }
    notifyListeners();
  }

  void removeRowAt(int rowIndex) {
    if (rowIndex < numberOfRows) {
      rows.removeAt(rowIndex);
    } else {
      debugPrint('out of bounds');
    }
    notifyListeners();
  }

  void printContent() {
    print('TableValueHolder:');
    StringBuffer sb = StringBuffer();
    header.asMap().forEach((index, element) {
      sb.write(element);
      if (index < header.length - 1) {
        sb.write(' | ');
      }
    });
    print(sb.toString());
    rows.asMap().forEach((index, row) {
      StringBuffer sb = StringBuffer();
      row.asMap().forEach((index, element) {
        sb.write(element.toString());
        if (index < row.length - 1) {
          sb.write(' | ');
        }
      });
      print(sb.toString());
    });
  }
}