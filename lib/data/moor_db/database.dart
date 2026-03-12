import 'package:drift/drift.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/moor_db/briefings_dao.dart';
import 'package:ppp/data/moor_db/slides_dao.dart';
import 'package:ppp/data/moor_db/type_converters.dart';

part 'database.g.dart';

class Briefings extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();

  DateTimeColumn get created =>
      dateTime().clientDefault(() => DateTime.now())();
  DateTimeColumn get lastEdit =>
      dateTime().clientDefault(() => DateTime.now())();

  IntColumn get sortPosition => integer()();
  BoolColumn get starred => boolean().withDefault(const Constant(false))();
}

class BriefingWithStats {
  final Briefing briefing;
  final DateTime? lastEdit;
  final int slidesCount;

  BriefingWithStats(this.briefing, this.lastEdit, this.slidesCount);
}

class Slides extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get briefing => integer()
      .customConstraint('REFERENCES briefings(id) ON DELETE CASCADE')();
  IntColumn get type => intEnum<SlideType>()();

  TextColumn get name => text()();
  TextColumn get content => text().nullable()();
  TextColumn get data => text().map(const SlideDataConverter()).nullable()();

  DateTimeColumn get lastEdit =>
      dateTime().clientDefault(() => DateTime.now())();
  IntColumn get sortPosition => integer()();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
  // TODO @CS: to undo delete must save all fields from here! how do we go about it ?
}

class SlideBackups extends Table {
  IntColumn get slideId =>
      integer().customConstraint('REFERENCES slides(id) ON DELETE CASCADE')();

  TextColumn get name => text()();
  TextColumn get content => text().nullable()();
  TextColumn get data => text().map(const SlideDataConverter()).nullable()();
  DateTimeColumn get lastEdit => dateTime().nullable()();
  DateTimeColumn get briefingEdit => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {slideId};
}

@DriftDatabase(
    include: {'queries.drift'},
    tables: [Briefings, Slides, SlideBackups],
    daos: [BriefingsDao, SlidesDao])
class Database extends _$Database {
  Database(QueryExecutor e) : super(e);

  @override
  int get schemaVersion => 5;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        beforeOpen: (OpeningDetails details) async {
          await customStatement('PRAGMA foreign_keys = ON;');
        },
        onUpgrade: (Migrator m, from, to) async {
          if (from <= 1) {
            await m.addColumn(briefings, briefings.lastEdit);
          }
          if (from <= 2) {
            await m.addColumn(slideBackups, slideBackups.lastEdit);
          }
          if (from <= 3) {
            await m.addColumn(slideBackups, slideBackups.briefingEdit);
          }
          if (from <= 4) {
            await m.addColumn(slides, slides.deleted);
          }
        },
      );
}
