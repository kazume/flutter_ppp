import 'package:drift/drift.dart';
import 'package:ppp/data/moor_db/database.dart';

part 'briefings_dao.g.dart';

@DriftAccessor(tables: [Briefings, Slides])
class BriefingsDao extends DatabaseAccessor<Database> with _$BriefingsDaoMixin {
  BriefingsDao(Database db) : super(db);

  Future<int> create(String name, [DateTime? creationDate]) async {
    final maxPosition = await _maxSortPosition() ?? -1;

    final insertCompanion = BriefingsCompanion.insert(
      name: name,
      sortPosition: maxPosition + 1,
      created: (creationDate != null) ? Value(creationDate) : Value.absent(),
    );

    return into(briefings).insert(insertCompanion);
  }

  Future<Briefing> get(int id) =>
      (select(briefings)..where((briefing) => briefing.id.equals(id)))
          .getSingle();

  // helpers
  Future<List<Briefing>> getAll() => (select(briefings)
        ..orderBy([(b) => OrderingTerm.asc(briefings.sortPosition)]))
      .get();

  Future<int> insertDummy() async => into(briefings)
      .insert(BriefingsCompanion.insert(name: 'Dummy', sortPosition: 0));

  Future<bool> remove(int id) async {
    final numberDeleted = await (delete(briefings)
          ..where((briefing) => briefing.id.equals(id)))
        .go();
    return numberDeleted == 1;
  }

  Future<bool> rename(int id, String to) async {
    final updatedValue = BriefingsCompanion(
      name: Value(to),
      lastEdit: Value(DateTime.now()),
    );

    return 1 ==
        await (update(briefings)..where((briefing) => briefing.id.equals(id)))
            .write(updatedValue);
  }

  Stream<Briefing> watch(int id) =>
      (select(briefings)..where((briefing) => briefing.id.equals(id)))
          .watchSingle();

  Stream<List<Briefing>> watchAll() => (select(briefings)
        ..orderBy([(b) => OrderingTerm.asc(briefings.sortPosition)]))
      .watch();

  //TODO: make sure briefings are always used with the Stats where appropriate!
  // (maybe change naming: make it 'get'/'watch' and 'getWithoutStats'/...)

  Stream<List<BriefingWithStats>> watchAllWithStats() {
    final maxLastEdit = slides.lastEdit.unixepoch.max();
    final countSlides = slides.id.count();
    final query = select(briefings).join([
      leftOuterJoin(
        slides,
        slides.briefing.equalsExp(briefings.id) & slides.deleted.equals(false),
      ),
    ]);

    query
      ..addColumns([maxLastEdit, countSlides])
      ..groupBy([briefings.id]);
    // ..orderBy([OrderingTerm.desc(maxLastEdit)]);

    return query.watch().map((rows) {
      return rows.map((row) {
        final briefing = row.readTable(briefings);
        final count = row.read(countSlides);
        final lastEdit = row.read(maxLastEdit);
        final lastEditDateTime = (lastEdit != null)
            ? DateTime.fromMillisecondsSinceEpoch(lastEdit * 1000)
            : briefing.lastEdit;
        return BriefingWithStats(briefing, lastEditDateTime, count ?? 0);
      }).toList()
        ..sort((b, a) => a.lastEdit!.difference(b.lastEdit!).inSeconds);
    });
  }

  Stream<BriefingWithStats> watchWithStats(int id) {
    final maxLastEdit = slides.lastEdit.unixepoch.max();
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
      final briefing = row.readTableOrNull(briefings);
      if (briefing == null) {
        return BriefingWithStats(
          Briefing(
            id: -1,
            name: '',
            created: DateTime.now(),
            lastEdit: DateTime.now(),
            sortPosition: -1,
            starred: false,
          ),
          null,
          0,
        );
      }
      final count = row.read(countSlides);
      final lastEdit = row.read(maxLastEdit);
      final lastEditDateTime = (lastEdit != null)
          ? DateTime.fromMillisecondsSinceEpoch(lastEdit * 1000)
          : null;

      return BriefingWithStats(briefing, lastEditDateTime, count ?? 0);
    });
  }

  Future<int?> _maxSortPosition() async {
    final lastPosition = briefings.sortPosition.max();
    return (selectOnly(briefings)..addColumns([lastPosition]))
        .map((r) => r.read(lastPosition))
        .getSingle();
  }
}
