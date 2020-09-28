import 'package:flutter/material.dart';
import 'package:ppp/data/model/slides/personas_slide.dart';
import 'package:ppp/ui/extensions.dart';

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
    return LabeledStringList(
      label: _label,
      strings: _values.map((number) => number.toString()).toList(),
    );
  }
}

class LabeledStringList extends LabeledValueList<String> {
  LabeledStringList({
    String label = 'label',
    List<String> strings,
  }) : super(label, strings);

  LabeledNumberList toLabeledNumberList() {
    return LabeledNumberList(
      label: _label,
      numbers: _values.map((string) => num.tryParse(string) ?? 0).toList(),
    );
  }
}

class LabeledBooleanList extends LabeledValueList<bool> {
  LabeledBooleanList({
    String label = 'label',
    List<bool> booleans,
  }) : super(label, booleans);
}

class PersonaValueHolder with ChangeNotifier {
  final int id;
  int _avatarCodePoint;
  String _name;
  String _story;
  bool _isExpanded;

  PersonaValueHolder({
    @required Persona persona,
    bool isExpanded = false,
    // TODO: id is final, that means as long as the avatarIconCodePoint is used
    //  via the extension function getId() this is messed up and will have side
    //  effects when changing icon
  }) : id = persona.getId() {
    _avatarCodePoint = persona.avatarCodePoint;
    _name = persona.name;
    _story = persona.story;
    _isExpanded = isExpanded;
  }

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
