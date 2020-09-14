import 'package:flutter/foundation.dart';
import 'package:ppp/data/model/slide.dart';

class MinimumViableProductSlide extends Slide {
  MinimumViableProductSlide({
    @required int id,
    @required int briefingId,
    @required String name,
  }) : super(
          id: id,
          briefingId: briefingId,
          type: SlideType.MinimumViableProduct,
          name: name,
        );

  List<MVPItem> get all => (data.hasTable)
      ? data.tableRows.map((e) => MVPItem(e.header, e.marker == 1)).toList()
      : [];

  List<String> get mustHaves => (data.hasTable)
      ? data.tableRows
          .where((element) => element.marker == 1)
          .map((e) => e.header)
          .toList()
      : [];

  List<String> get niceToHaves => (data.hasTable)
      ? data.tableRows
          .where((element) => element.marker == 0)
          .map((e) => e.header)
          .toList()
      : [];

  void add(String what, bool isMustHave) =>
      data.addTableRow(what, null, isMustHave ? 1 : 0);

  void changeAt(int index, String what) => data.tableRows[index].header = what;
  void deleteAt(int index) => data.deleteTableRow(index);

  void makeMustHaveAt(int index) => data.tableRows[index].marker = 1;

  void makeOptionalAt(int index) => data.tableRows[index].marker = 0;

  void move({@required int from, @required int to}) =>
      data.moveTableRow(from: from, to: to);
}

class MVPItem {
  final String what;
  final bool isMustHave;

  MVPItem(this.what, this.isMustHave);
}
