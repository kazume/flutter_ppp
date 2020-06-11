import 'package:ppp/data/model/briefing.dart';
import 'package:ppp/data/moor_db/database.dart' as db;

Briefing fromDatabase(db.Briefing briefing) {
  if (briefing == null) return null;
  return Briefing(
      id: briefing.id, name: briefing.name, starred: briefing.starred);
}
