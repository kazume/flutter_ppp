import 'package:moor/moor.dart';
import 'package:ppp/data/moor_db/database.dart';

part 'slides_dao.g.dart';

@UseDao(tables: [Slides])
class SlidesDao extends DatabaseAccessor<Database> with _$SlidesDaoMixin {
  SlidesDao(Database db) : super(db);
}
