import 'package:flutter/foundation.dart';
import 'package:moor/moor.dart';
import 'package:ppp/data/model/slide.dart' show SlideData, SlideType;
import 'package:ppp/data/moor_db/database.dart';

part 'slides_dao.g.dart';

@UseDao(tables: [], include: {'queries.moor'})
class SlidesDao extends DatabaseAccessor<Database> with _$SlidesDaoMixin {
  SlidesDao(Database db) : super(db);

  Future<bool> changeContent(int? id, String to) async =>
      1 ==
      await (update(slides)..where((slide) => slide.id.equals(id))).write(
          SlidesCompanion(content: Value(to), lastEdit: Value(DateTime.now())));

  Future<int> create(int briefingId, SlideType type, String name,
      {String? content, SlideData? data}) async {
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

  Future<void> discardEdit(int? id) async {
    transaction(() async {
      final backup = await (select(slideBackups)
            ..where((s) => s.slideId.equals(id)))
          .getSingle();
      final rowCount =
          await (update(slides)..where((s) => s.id.equals(id))).write(
        SlidesCompanion(
          name: Value(backup.name),
          content:
              (backup.content != null) ? Value(backup.content) : Value.absent(),
          data: (backup.data != null) ? Value(backup.data) : Value.absent(),
          lastEdit: (backup.lastEdit != null)
              ? Value(backup.lastEdit!)
              : Value.absent(),
        ),
      );
      if (rowCount != 1) {
        debugPrint('something wrong with restoring backup of slide');
      } else {
        debugPrint('should have restored the slide...');

        if (backup.briefingEdit != null) {
          final slide = await get(id);
          await (update(briefings)
                ..where((tbl) => tbl.id.equals(slide.briefing)))
              .write(BriefingsCompanion(lastEdit: Value(backup.briefingEdit!)));
        }
      }
      await (delete(slideBackups)..where((s) => s.slideId.equals(id))).go();
    });
  }

  Future<void> wipeSlideBackups() => (delete(slideBackups)).go();

  Future<void> doBackup(int id, {DateTime? briefingLastEdit}) async {
    Slide slide = await get(id);
    //if (briefingLastEdit != null) {
    //  print('Briefing last Edit = $briefingLastEdit');
    //}
    var backup = SlideBackupsCompanion.insert(
      slideId: Value(slide.id),
      name: slide.name,
      content: (slide.content != null) ? Value(slide.content) : Value.absent(),
      data: (slide.data != null) ? Value(slide.data) : Value.absent(),
      lastEdit: Value(slide.lastEdit),
      briefingEdit: (briefingLastEdit == null)
          ? const Value.absent()
          : Value(briefingLastEdit),
    );
    await into(slideBackups).insert(backup, mode: InsertMode.insertOrReplace);
    //debugPrint('slides_dao: made backup of Slide "${slide.name}"');
  }

  Future<Slide> get(int? id) =>
      (select(slides)..where((slide) => slide.id.equals(id))).getSingle();

  Future<List<Slide>> getAllForBriefing(int? id) => (select(slides)
        ..where((slide) => slide.briefing.equals(id))
        ..where((slide) => slide.deleted.equals(false))
        ..orderBy([(s) => OrderingTerm.asc(s.sortPosition)]))
      .get();

  Future<void> move(
      int briefingId, int? slideId, int fromPosition, int toPosition) async {
    //print('move from $fromPosition to $toPosition');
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
      await (update(slides)..where((s) => s.id.equals(slideId))).write(
        SlidesCompanion(
          sortPosition: Value(movePosition),
          lastEdit: Value(DateTime.now()),
        ),
      );
    });
  }

  Future<bool> remove(int id) async {
    final deletedSlide = await get(id);
    final briefing = await (select(briefings)
          ..where((tbl) => tbl.id.equals(deletedSlide.briefing)))
        .getSingle();
    await doBackup(id, briefingLastEdit: briefing.lastEdit);

    await (delete(slides)..where((tbl) => tbl.deleted.equals(true))).go();

    final deleteSuccessful = (1 ==
        await (update(slides)..where((tbl) => tbl.id.equals(id)))
            .write(SlidesCompanion(deleted: Value(true))));
    if (deleteSuccessful) {
      await (update(briefings)
            ..where((briefing) => briefing.id.equals(deletedSlide.briefing)))
          .write(BriefingsCompanion(lastEdit: Value(DateTime.now())));
    }
    return deleteSuccessful;
  }

  Future<bool> rename(int id, String to) async =>
      1 ==
      await (update(slides)..where((slide) => slide.id.equals(id))).write(
          SlidesCompanion(name: Value(to), lastEdit: Value(DateTime.now())));

  // TODO: [cs] re-ordering of slides -- check the moor api on that
  Future<void> setPosition(int id, int i) =>
      (update(slides)..where((s) => s.id.equals(id)))
          .write(SlidesCompanion(sortPosition: Value(i)));

  Future<bool> updateData(int id, SlideData? data) async =>
      1 ==
      await (update(slides)..where((slide) => slide.id.equals(id)))
          .write(SlidesCompanion(data: Value(data)));

  Future<bool> updateSlide(SlidesCompanion slide) async {
    final updatedSlide = slide.copyWith(lastEdit: Value(DateTime.now()));
    return 1 ==
        await (update(slides)..where((s) => s.id.equals(slide.id.value)))
            .write(updatedSlide);
  }

  Stream<List<Slide>> watchAllForBriefing(int? id) => (select(slides)
        ..where((slide) => slide.briefing.equals(id))
        ..where((slide) => slide.deleted.equals(false))
        ..orderBy([(s) => OrderingTerm.asc(s.sortPosition)]))
      .watch();

  Future<int?> _maxSortPosition(int? briefingId) async {
    final lastPosition = slides.sortPosition.max();
    return (selectOnly(slides)
          ..addColumns([lastPosition])
          ..where(slides.briefing.equals(briefingId)))
        .map((r) => r.read(lastPosition))
        .getSingle();
  }

  Future<List<Slide>> getImageSlidesMarkedDeleted() => (select(slides)
        ..where((s) =>
            s.deleted.equals(true) & s.type.equalsValue(SlideType.Images)))
      .get();

  Future<bool> undoLastSlideDelete() async {
    final query = select(slideBackups)
        .join([innerJoin(slides, slideBackups.slideId.equalsExp(slides.id))])
      ..where(slides.deleted.equals(true));
    final queryResult = await query.getSingle();
    final slideBackup = queryResult.readTable(slideBackups);

    final updatedRows = await (update(slides)
          ..where((slide) => slide.id.equals(slideBackup.slideId)))
        .write(SlidesCompanion(deleted: Value(false)));

    if (updatedRows != 1) {
      debugPrint(
          'funny thing.. there were obviously $updatedRows slides in deletion');
    } else {
      //print('undo should have worked');
      debugPrint('dP: undo should have worked');
    }

    await discardEdit(slideBackup.slideId);

    return (updatedRows == 1);
  }
}
