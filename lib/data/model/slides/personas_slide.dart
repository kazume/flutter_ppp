import 'package:flutter/material.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';

final allPersonas = [
  PppIcons.personas_01,
  PppIcons.personas_02,
  PppIcons.personas_03,
  PppIcons.personas_04,
  PppIcons.personas_05,
  PppIcons.personas_06,
  PppIcons.personas_07,
  PppIcons.personas_08,
  PppIcons.personas_09,
  PppIcons.personas_10,
];

class Persona {
  final IconData
      avatar; // TODO: decouple this UI part from the data! (joint session ez/cs)
  final String name;
  final String story;

  Persona(this.avatar, this.name, this.story);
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

  @override
  String get editHint => 'tap\'n type, swipe to delete';

  List<Persona> get personas => (data?.tableRows == null) ? [] : data.tableRows
      .map((e) => Persona(allPersonas[e.marker], e.header, e.content))
      .toList();
  void addPersona(int avatarIndex, String name, String story) {
    if (avatarIndex < 0 || avatarIndex >= allPersonas.length) return;

    data.addRow(name, story);
    data.tableRows.last.marker = avatarIndex;
  }

  void changeStoryAt(int index, String story) =>
      data.tableRows[index].content = story;

  void movePersona({@required int from, @required int to}) =>
      data.moveRow(from: from, to: to);

  void removePersonaAt(int index) => data.deleteRow(index);

  void renamePersonaAt(int index, String name) =>
      data.tableRows[index].header = name;
}
