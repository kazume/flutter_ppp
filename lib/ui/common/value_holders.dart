import 'package:flutter/material.dart';
import 'package:ppp/data/model/slides/personas_slide.dart';

/// Abstract class containing a String label and List of T.
/// The ChangeNotifier allows you to attach listeners and get notified when
/// label or values are changed.
abstract class LabeledValueList<T> with ChangeNotifier {
  String _label;
  List<T> _values;

  LabeledValueList(String label, List<T> values)
      : _label = label,
        _values = values;

  String get label => _label;

  set label(String newLabel) {
    _label = newLabel;
    notifyListeners();
  }

  List<T> get values => _values;

  set values(List<T> newValues) {
    _values = List.of(newValues);
    notifyListeners();
  }

  void addValue(T value) {
    _values.add(value);
    notifyListeners();
  }

  void removeValueAt(int index) {
    print('removing value at $index');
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
    required String label,
    required List<num> numbers,
  }) : super(label, numbers);

  LabeledStringList toLabeledStringList() {
    return LabeledStringList(
      label: _label,
      strings: _values.map((number) => number.toString()).toList(),
    );
  }
}

class LabeledStringList extends LabeledValueList<String> {
  LabeledStringList({
    required String label,
    required List<String> strings,
  }) : super(label, strings);

  LabeledNumberList toLabeledNumberList() {
    return LabeledNumberList(
      label: _label,
      numbers: _values.map((string) => num.tryParse(string!) ?? 0).toList(),
    );
  }
}

class LabeledBooleanList extends LabeledValueList<bool> {
  LabeledBooleanList({
    required String label,
    required List<bool> booleans,
  }) : super(label, booleans);
}

class PersonaValueHolder with ChangeNotifier {
  final int id;
  int _avatarCodePoint;
  String _name;
  String _story;
  bool _isExpanded;

  PersonaValueHolder({
    required Persona persona,
    bool isExpanded = false,
  })  : id = persona.uniqueId,
        _isExpanded = isExpanded,
        _avatarCodePoint = persona.avatarCodePoint,
        _name = persona.name,
        _story = persona.story;

  int get avatarCodePoint => _avatarCodePoint;

  String get name => _name;

  String get story => _story;

  bool get isExpanded => _isExpanded;

  set avatarCodePoint(int codePoint) {
    _avatarCodePoint = codePoint;
    notifyListeners();
  }

  set name(String name) {
    _name = name;
    notifyListeners();
  }

  set story(String story) {
    _story = story;
    notifyListeners();
  }

  set isExpanded(bool isExpanded) {
    _isExpanded = isExpanded;
    notifyListeners();
  }
}
