import 'package:moor/moor.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/moor_db/briefings_dao.dart';
import 'package:ppp/data/moor_db/slides_dao.dart';
import 'package:ppp/data/moor_db/type_converters.dart';

part 'database.g.dart';

class Briefings extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get sortPosition => integer()();

  BoolColumn get starred => boolean().withDefault(const Constant(false))();
  DateTimeColumn get created =>
      dateTime().clientDefault(() => DateTime.now())();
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
}

class SlideBackups extends Table {
  IntColumn get slideId =>
      integer().customConstraint('REFERENCES slides(id) ON DELETE CASCADE')();
  TextColumn get name => text()();
  TextColumn get content => text().nullable()();
  TextColumn get data => text().map(const SlideDataConverter()).nullable()();

  @override
  Set<Column> get primaryKey => {slideId};
}

class BriefingWithStats {
  final Briefing briefing;
  final DateTime lastEdit;
  final int slidesCount;

  BriefingWithStats(this.briefing, this.lastEdit, this.slidesCount);
}

@UseMoor(
    include: {'queries.moor'},
    tables: [Briefings, Slides, SlideBackups],
    daos: [BriefingsDao, SlidesDao])
class Database extends _$Database {
  Database(QueryExecutor e) : super(e);

  @override
  // TODO: implement migration
  MigrationStrategy get migration => MigrationStrategy(
        beforeOpen: (OpeningDetails details) async {
          await customStatement('PRAGMA foreign_keys = ON;');
        },
      );

  @override
  int get schemaVersion => 1;
}
