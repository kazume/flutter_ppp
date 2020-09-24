import 'package:flutter/foundation.dart';
import 'package:ppp/data/model/slide.dart';

class Persona {
  final int avatarCodePoint;
  final String name;
  final String story;

  Persona(this.avatarCodePoint, this.name, this.story);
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
          .map((e) => Persona(e.marker, e.header, e.content))
          .toList();

  void addPersona(int avatarIndex, String name, String story) {
    data.addTableRow(name, story);
    data.tableRows.last.marker = avatarIndex;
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
