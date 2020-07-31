import 'package:flutter/material.dart';

class RowValueHolder with ChangeNotifier {
  String _label;
  List<String> _values;

  RowValueHolder({
    String label = 'xLabel',
    List<String> values,
  }) {
    _label = label;
    if (values != null) {
      _values = values;
    } else {
      _values = List<String>();
    }
  }

  String get label => _label;

  void setLabel(String newLabel, [bool shouldNotifyListeners = true]) {
    _label = newLabel;
    if (shouldNotifyListeners) {
      notifyListeners();
    }
  }

  List<String> get values => _values;

  set values(List<String> newValues) {
    _values = newValues;
    notifyListeners();
  }

  void setValueAt(String value, int index) {
    _values[index] = value;
    notifyListeners();
  }

  void removeValueAt(int index) {
    _values.removeAt(index);
    notifyListeners();
  }

  @override
  String toString() {
    StringBuffer sb = StringBuffer('RowValueHolder:\n');
    sb.write('$label');
    values.forEach((value) => sb.write(' | $value'));
    return sb.toString();
  }
}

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
  String _label = 'LABEL';
  final _seriesLabels = List<String>();
  final _xLabels = List<String>();
  final _values = List<List<String>>();

  TableValueHolder({
    String label,
    List<String> seriesLabels,
    List<String> xLabels,
    List<List<String>> values,
    int rows = 0,
    int columns = 0,
  }) {
    reset(
      label: label,
      seriesLabels: seriesLabels,
      xLabels: xLabels,
      values: values,
      rows: rows,
      columns: columns,
    );
    notifyListeners();
  }

  String get label => _label;

  set label(String label) {
    _label = label;
    notifyListeners();
  }

  List<String> get xLabels => _xLabels;

  List<String> get seriesLabels => _seriesLabels;

  List<List<String>> get values => _values;

  void clear() {
    _values.clear();
    _xLabels.clear();
    _seriesLabels.clear();
    notifyListeners();
  }

  void reset({
    String label,
    List<String> seriesLabels,
    List<String> xLabels,
    List<List<String>> values,
    int rows = 0,
    int columns = 0,
  }) {
    if (label != null) {
      this._label = label;
    }
    //debugPrint('clearing all lists');
    _seriesLabels.clear();
    _xLabels.clear();
    _values.clear();

    if (seriesLabels != null && xLabels != null && values != null) {
      _seriesLabels.addAll(seriesLabels);
      _xLabels.addAll(xLabels);
      _values.addAll(values);
    } else {
      for (int k = 0; k < columns; k++) {
        _seriesLabels.add('seriesLabel$k');
      }
      for (int i = 0; i < rows; i++) {
        _xLabels.add('xLabel$i');
        _values.add(List<String>());
        for (int j = 0; j < columns; j++) {
          _values[i].add('value$i$j');
        }
      }
    }
    notifyListeners();
  }

  String getValueAt(int columnIndex, int rowIndex) {
    String returnValue;
    try {
      returnValue = _values[columnIndex][rowIndex];
    } on Exception catch (e) {
      print(e.toString());
    }
    return returnValue;
  }

  List<String> getRowAt(int rowIndex) {
    return _values[rowIndex];
  }

  void setValueAt(int rowIndex, int columnIndex, String value) {
    debugPrint('setting value $value on ($rowIndex, $columnIndex)');
    if (rowIndex < xLabels.length && columnIndex < seriesLabels.length) {
      _values[rowIndex][columnIndex] = value;
    } else {
      debugPrint('out of bounds');
    }
    notifyListeners();
  }

  void addRow(String xLabel, List<String> values) {
    _xLabels.add(xLabel);
    _values.add(values);
    notifyListeners();
  }

  void addAll(List<List<String>> values) {
    if (values == null) {
      debugPrint('values = null');
      return;
    }
    final numberOfSeries = seriesLabels.length;
    final numberOfRows = xLabels.length;
    if (values.length != numberOfRows) {
      debugPrint('values not valid');
      return;
    }
    values.forEach((list) {
      if (list.length != numberOfSeries) {
        debugPrint('values not valid');
        return;
      }
    });
    _values.clear();
    _values.addAll(values);
    notifyListeners();
  }

  void removeSeriesAt(int columnIndex) {
    if (columnIndex < seriesLabels.length) {
      _seriesLabels.removeAt(columnIndex);
      _values.forEach((row) {
        row.removeAt(columnIndex);
      });
    } else {
      debugPrint('out of bounds');
    }
    notifyListeners();
  }

  void removeRowAt(int rowIndex) {
    if (rowIndex < xLabels.length) {
      _xLabels.removeAt(rowIndex);
      _values.removeAt(rowIndex);
    } else {
      debugPrint('out of bounds');
    }
    notifyListeners();
  }

  void printContent() {
    print('TableValueHolder:');
    StringBuffer sb = StringBuffer();
    sb.write(_label);
    _seriesLabels.asMap().forEach((index, element) {
      sb.write(' | ');
      sb.write(element);
    });
    print(sb.toString());
    _values.asMap().forEach((index, row) {
      StringBuffer sb = StringBuffer();
      sb.write(_xLabels[index]);
      row.asMap().forEach((index, element) {
        sb.write(' | ');
        sb.write(element.toString());
      });
      print(sb.toString());
    });
  }
}
