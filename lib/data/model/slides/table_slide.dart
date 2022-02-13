import 'package:ppp/data/model/slide.dart';

class TableSlide extends Slide {
  TableSlide({
    required int id,
    required int briefingId,
    required String name,
  }) : super(
          id: id,
          briefingId: briefingId,
          type: SlideType.Table,
          name: name,
        );

  List<HeaderAndContent>? get tableRows =>
      (data?.tableRows != null) ? data!.tableRows : [];

  void add(String title, String content) => data!.addTableRow(title, content);

  void changeContentAt(int index, String? newContent) =>
      data!.tableRows![index].content = newContent;

  void changeTitleAt(int index, String newTitle) =>
      data!.tableRows![index].header = newTitle;

  void deleteAt(int index) => data!.deleteTableRow(index);

  // TODO: reordering down doesn't work
  void move({required int from, required int to}) =>
      data!.moveTableRow(from: from, to: to);
}
