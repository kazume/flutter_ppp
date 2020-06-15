import 'package:moor/moor.dart';
import 'package:ppp/data/moor_db/database.dart';

part 'briefings_dao.g.dart';

@UseDao(tables: [Briefings, Slides])
class BriefingsDao extends DatabaseAccessor<Database> with _$BriefingsDaoMixin {
  BriefingsDao(Database db) : super(db);

  Future<List<Briefing>> getAll() => (select(briefings)
        ..orderBy([(b) => OrderingTerm.asc(briefings.sortPosition)]))
      .get();
  Stream<List<Briefing>> watchAll() => (select(briefings)
        ..orderBy([(b) => OrderingTerm.asc(briefings.sortPosition)]))
      .watch();

  // helpers
  Future<int> _maxSortPosition() async {
    final lastPosition = briefings.sortPosition.max();
    return (selectOnly(briefings)..addColumns([lastPosition]))
        .map((r) => r.read(lastPosition))
        .getSingle();
  }

  Future<int> create(String name) async {
    final maxPosition = await _maxSortPosition() ?? -1;

    final insertCompanion = BriefingsCompanion.insert(
      name: name,
      sortPosition: maxPosition + 1,
    );

    return into(briefings).insert(insertCompanion);
  }

  Future<Briefing> get(int id) =>
      (select(briefings)..where((briefing) => briefing.id.equals(id)))
          .getSingle();
  Stream<Briefing> watch(int id) =>
      (select(briefings)..where((briefing) => briefing.id.equals(id)))
          .watchSingle();

  Future<bool> remove(int id) async {
    final numberDeleted = await (delete(briefings)
          ..where((briefing) => briefing.id.equals(id)))
        .go();
    return numberDeleted == 1;
  }

  Stream<BriefingWithStats> watchWithStats(int id) {
    final maxLastEdit = slides.lastEdit.secondsSinceEpoch.max();
    final countSlides = slides.id.count();

    final query = select(briefings).join([
      leftOuterJoin(
        slides,
        slides.briefing.equalsExp(briefings.id),
      ),
    ]);

    query
      ..addColumns([maxLastEdit, countSlides])
      ..where(briefings.id.equals(id));

    return query.watchSingle().map((row) {
      final briefing = row.readTable(briefings);
      final count = row.read(countSlides);
      final lastEdit = row.read(maxLastEdit);
      final lastEditDateTime = (lastEdit != null)
          ? DateTime.fromMillisecondsSinceEpoch(lastEdit * 1000)
          : null;

      return BriefingWithStats(briefing, lastEditDateTime, count);
    });
  }

  Stream<List<BriefingWithStats>> watchAllWithStats() {
    final maxLastEdit = slides.lastEdit.secondsSinceEpoch.max();
    final countSlides = slides.id.count();
    final query = select(briefings).join([
      leftOuterJoin(
        slides,
        slides.briefing.equalsExp(briefings.id),
      ),
    ]);

    query
      ..addColumns([maxLastEdit, countSlides])
      ..groupBy([briefings.id]);

    return query.watch().map((rows) {
      return rows.map((row) {
        final briefing = row.readTable(briefings);
        final count = row.read(countSlides);
        final lastEdit = row.read(maxLastEdit);
        final lastEditDateTime = (lastEdit != null)
            ? DateTime.fromMillisecondsSinceEpoch(lastEdit * 1000)
            : null;
        return BriefingWithStats(briefing, lastEditDateTime, count);
      }).toList();
    });
  }

  Future<bool> rename(int id, String to) async {
    return 1 ==
        await (update(briefings)..where((briefing) => briefing.id.equals(id)))
            .write(BriefingsCompanion(name: Value(to)));
  }

  Future<int> insertDummy() async => into(briefings)
      .insert(BriefingsCompanion.insert(name: 'Dummy', sortPosition: 0));
}
