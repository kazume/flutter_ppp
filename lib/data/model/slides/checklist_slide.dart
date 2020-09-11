import 'package:flutter/foundation.dart';
import 'package:ppp/data/model/slide.dart';

class ChecklistItem {
  final String name;
  final bool checked;

  ChecklistItem(this.name, this.checked);
}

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

  List<ChecklistItem> get items => (data?.tableRows != null)
      ? data.tableRows
          .map((e) => ChecklistItem(e.header, e.marker == 1))
          .toList()
      : [];

  void add(String item) {
    data.addTableRow(item, null, 0);
  }

  void move(int from, int to) {
    data.moveTableRow(from: from, to: to);
  }

  void removeAt(int index) {
    data.deleteTableRow(index);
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
