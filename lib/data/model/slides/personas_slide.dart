import 'package:flutter/foundation.dart';
import 'package:ppp/data/model/slide.dart';

// TODO: can we have a unique id for each Persona in the DB?
class Persona {
  final int avatarCodePoint;
  final String name;
  final String story;
  final int uniqueId;

  Persona(this.avatarCodePoint, this.name, this.story, this.uniqueId);

  Persona.withNewId(this.avatarCodePoint, this.name, this.story)
      : uniqueId = DateTime.now().millisecondsSinceEpoch;
}

class PersonasSlide extends Slide {
  PersonasSlide(
      {@required int id, @required int briefingId, @required String name})
      : super(
          id: id,
          briefingId: briefingId,
          type: SlideType.Personas,
          name: name,
        );

  List<Persona> get personas => (data?.tableRows == null)
      ? []
      : data.tableRows
          .map((e) => Persona(e.marker, e.header, e.content, e.timestamp))
          .toList();

  void addPersona(Persona persona) {
    data.addTableRow(persona.name, persona.story);
    data.tableRows.last.marker = persona.avatarCodePoint;
  }

  void changeStoryAt(int index, String story) =>
      data.tableRows[index].content = story;

  void movePersona({@required int from, @required int to}) =>
      data.moveTableRow(from: from, to: to);

  void removePersonaAt(int index) => data.deleteTableRow(index);

  void renamePersonaAt(int index, String name) =>
      data.tableRows[index].header = name;

  void changePersonaIconAt(int index, int iconCodePoint) {
    data.tableRows[index].marker = iconCodePoint;
  }
}
