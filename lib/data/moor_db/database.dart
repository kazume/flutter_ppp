import 'package:moor/moor.dart';
import 'package:ppp/data/moor_db/briefings_dao.dart';

part 'database.g.dart';

class Briefings extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get sortPosition => integer()();

  BoolColumn get starred => boolean().withDefault(const Constant(false))();
  DateTimeColumn get created =>
      dateTime().clientDefault(() => DateTime.now())();
}

@UseMoor(tables: [Briefings], daos: [BriefingsDao])
class Database extends _$Database {
  Database(QueryExecutor e) : super(e);

  @override
  int get schemaVersion => 1;
}
