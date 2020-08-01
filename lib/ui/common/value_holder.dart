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

  void addValue(String value) {
    _values.add(value);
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
