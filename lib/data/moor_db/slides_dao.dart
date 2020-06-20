import 'package:moor/moor.dart';
import 'package:ppp/data/model/slide.dart' show SlideData, SlideType;
import 'package:ppp/data/moor_db/database.dart';

part 'slides_dao.g.dart';

@UseDao(tables: [], include: {'queries.moor'})
class SlidesDao extends DatabaseAccessor<Database> with _$SlidesDaoMixin {
  SlidesDao(Database db) : super(db);

  // helpers
  Future<int> _maxSortPosition(int briefingId) async {
    final lastPosition = slides.sortPosition.max();
    return (selectOnly(slides)
          ..addColumns([lastPosition])
          ..where(slides.briefing.equals(briefingId)))
        .map((r) => r.read(lastPosition))
        .getSingle();
  }

  Future<int> create(int briefingId, SlideType type, String name,
      {String content, SlideData data}) async {
    final insertPosition = (await _maxSortPosition(briefingId)) ?? -1;

    var insertCompanion = SlidesCompanion.insert(
        briefing: briefingId,
        type: type,
        name: name,
        sortPosition: insertPosition + 1);

    if (content != null) {
      insertCompanion = insertCompanion.copyWith(content: Value(content));
    }
    if (data != null) {
      insertCompanion = insertCompanion.copyWith(data: Value(data));
    }

    return into(slides).insert(insertCompanion);
  }

  Future<Slide> get(int id) =>
      (select(slides)..where((slide) => slide.id.equals(id))).getSingle();

  Future<List<Slide>> getAllForBriefing(int id) => (select(slides)
        ..where((slide) => slide.briefing.equals(id))
        ..orderBy([(s) => OrderingTerm.asc(s.sortPosition)]))
      .get();

  Stream<List<Slide>> watchAllForBriefing(int id) => (select(slides)
        ..where((slide) => slide.briefing.equals(id))
        ..orderBy([(s) => OrderingTerm.asc(s.sortPosition)]))
      .watch();

  Future<bool> rename(int id, String to) async =>
      1 ==
      await (update(slides)..where((slide) => slide.id.equals(id))).write(
          SlidesCompanion(name: Value(to), lastEdit: Value(DateTime.now())));

  Future<bool> changeContent(int id, String to) async =>
      1 ==
      await (update(slides)..where((slide) => slide.id.equals(id))).write(
          SlidesCompanion(content: Value(to), lastEdit: Value(DateTime.now())));

  Future<bool> updateData(int id, SlideData data) async =>
      1 ==
      await (update(slides)..where((slide) => slide.id.equals(id)))
          .write(SlidesCompanion(data: Value(data)));

  Future<bool> remove(int id) async =>
      1 == await (delete(slides)..where((slide) => slide.id.equals(id))).go();

  // TODO: [cs] re-ordering of slides -- check the moor api on that
  Future<void> move(
      int briefingId, int slideId, int fromPosition, int toPosition) async {
    print('move from $fromPosition to $toPosition');
    final movePosition =
        (fromPosition < toPosition) ? toPosition - 1 : toPosition;
    final updateValue = (fromPosition < movePosition) ? -1 : 1;
    final lowerBound =
        (fromPosition < movePosition) ? fromPosition : movePosition;
    final upperBound =
        (fromPosition > movePosition) ? fromPosition : movePosition;
    return transaction(() async {
      await updateSlidePosition(
          updateValue, briefingId, lowerBound, upperBound);
      await (update(slides)..where((s) => s.id.equals(slideId)))
          .write(SlidesCompanion(sortPosition: Value(movePosition)));
    });
  }

  Future<void> setPosition(int id, int i) =>
      (update(slides)..where((s) => s.id.equals(id)))
          .write(SlidesCompanion(sortPosition: Value(i)));
}
