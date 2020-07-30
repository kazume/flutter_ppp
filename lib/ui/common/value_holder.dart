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
