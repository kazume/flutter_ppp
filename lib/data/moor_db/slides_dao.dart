import 'package:moor/moor.dart';
import 'package:ppp/data/model/slide.dart' show SlideData, SlideType;
import 'package:ppp/data/moor_db/database.dart';

part 'slides_dao.g.dart';

@UseDao(tables: [Slides])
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
      {String content}) async {
    final insertPosition = (await _maxSortPosition(briefingId)) ?? -1;

    var insertCompanion = SlidesCompanion.insert(
        briefing: briefingId,
        type: type,
        name: name,
        sortPosition: insertPosition + 1);

    if (content != null) {
      insertCompanion = insertCompanion.copyWith(content: Value(content));
    }

    return into(slides).insert(insertCompanion);
  }

  Future<Slide> get(int id) =>
      (select(slides)..where((slide) => slide.id.equals(id))).getSingle();

  Stream<List<Slide>> watchAllSlidesForBriefing(int id) => (select(slides)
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
}
