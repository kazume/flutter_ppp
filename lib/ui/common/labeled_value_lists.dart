import 'package:flutter/material.dart';

/// Abstract class containing a String label and List of T.
/// The ChangeNotifier allows you to attach listeners and get notified when
/// label or values are changed.
abstract class LabeledValueList<T> with ChangeNotifier {
  String _label;
  final _values = List<T>();

  LabeledValueList(String label, [List<T> values]) {
    _label = label;
    if (values != null) {
      _values.addAll(values);
    }
  }

  String get label => _label;

  set label(String newLabel) {
    _label = newLabel;
    notifyListeners();
  }

  List<T> get values => _values;

  set values(List<T> newValues) {
    _values.clear();
    if (newValues != null) {
      _values.addAll(newValues);
    }
    notifyListeners();
  }

  void addValue(T value) {
    _values.add(value);
    notifyListeners();
  }

  void removeValueAt(int index) {
    _values.removeAt(index);
    notifyListeners();
  }

  void setValueAt(int index, T value) {
    _values[index] = value;
    notifyListeners();
  }

  @override
  String toString() {
    StringBuffer sb = StringBuffer('LabeledValueList:\n');
    sb.write('$label');
    values.forEach((value) => sb.write(' | $value'));
    return sb.toString();
  }
}

class LabeledNumberList extends LabeledValueList<num> {
  LabeledNumberList({
    String label = 'label',
    List<num> numbers,
  }) : super(label, numbers);

  LabeledStringList toLabeledStringList() {
    final strings = List<String>();
    _values.forEach((num) => strings.add(num.toString()));
    return LabeledStringList(
      label: _label,
      strings: strings,
    );
  }
}

class LabeledStringList extends LabeledValueList<String> {
  LabeledStringList({
    String label = 'label',
    List<String> strings,
  }) : super(label, strings);

  LabeledNumberList toLabeledNumberList() {
    final numbers = List<num>();
    _values.forEach((string) => numbers.add(num.tryParse(string) ?? 0));
    return LabeledNumberList(
      label: _label,
      numbers: numbers,
    );
  }
}
