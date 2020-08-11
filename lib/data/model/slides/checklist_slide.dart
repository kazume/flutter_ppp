import 'package:flutter/foundation.dart';
import 'package:ppp/data/model/slide.dart';

class ChecklistSlide extends Slide {
  ChecklistSlide({
    @required int id,
    @required int briefingId,
    @required String name,
  }) : super(
            id: id,
            briefingId: briefingId,
            type: SlideType.Checklist,
            name: name);

  @override
  String get editHint => 'tap tip top';

  List<ChecklistItemHolder> get items => (data?.tableRows != null)
      ? data.tableRows
          .map((e) => ChecklistItemHolder(e.header, e.marker == 1))
          .toList()
      : [];

  void add(String item) {
    data.addRow(item, null);
  }

  void removeAt(int index) {
    data.deleteRow(index);
  }

  void move(int from, int to) {
    data.moveRow(from: from, to: to);
  }

  void renameAt(int index, String to) {
    data.tableRows[index].header = to;
  }

  void toggleCheckedAt(int index) {
    if (data.tableRows[index].marker == 0) {
      data.tableRows[index].marker = 1;
    } else {
      data.tableRows[index].marker = 0;
    }
  }
}

class ChecklistItemHolder {
  final String name;
  final bool checked;

  ChecklistItemHolder(this.name, this.checked);
}
