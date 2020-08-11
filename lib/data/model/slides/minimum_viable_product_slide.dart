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

  void add(String what, bool isMustHave) =>
      data.addRow(what, null, isMustHave ? 1 : 0);

  void deleteAt(int index) => data.deleteRow(index);

  void move({@required int from, @required int to}) =>
      data.moveRow(from: from, to: to);

  void changeAt(int index, String what) => data.tableRows[index].header = what;

  void makeOptionalAt(int index) => data.tableRows[index].marker = 0;
  void makeMustHaveAt(int index) => data.tableRows[index].marker = 1;

  List<MVPHolder> get all => (data.hasTable)
      ? data.tableRows.map((e) => MVPHolder(e.header, e.marker == 1)).toList()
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
}

class MVPHolder {
  final String what;
  final bool isMustHave;

  MVPHolder(this.what, this.isMustHave);
}
