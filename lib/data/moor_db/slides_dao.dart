import 'package:moor/moor.dart';
import 'package:ppp/data/model/slide.dart' show SlideType;
import 'package:ppp/data/moor_db/database.dart';

part 'slides_dao.g.dart';

@UseDao(tables: [Slides])
class SlidesDao extends DatabaseAccessor<Database> with _$SlidesDaoMixin {
  SlidesDao(Database db) : super(db);

  Future<int> create(int briefingId, SlideType type, String name,
      {String content}) async {
    final insertCompanion = SlidesCompanion.insert(
        briefing: briefingId, type: type, name: name, sortPosition: 0);
    return into(slides).insert(insertCompanion);
  }

  Future<Slide> get(int id) =>
      (select(slides)..where((slide) => slide.id.equals(id))).getSingle();
}
