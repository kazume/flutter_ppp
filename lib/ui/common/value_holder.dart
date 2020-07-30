class ValueHolder {
  final List<String> values = List<String>();

  ValueHolder({List<String> initialValues}) {
    if (initialValues != null && initialValues.isNotEmpty) {
      values.addAll(initialValues);
    }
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
    final sb = StringBuffer('RowValueHolder: ');
    values.asMap().forEach((index, value) {
      sb.write(value);
      if (index < values.length - 1) {
        sb.write(' | ');
      }
    });
    print(sb.toString());
  }
}