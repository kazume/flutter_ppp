import 'package:flutter/foundation.dart';

class Briefing {
  int id;
  String name;
  int sortPosition;

  int get numberOfSlides => 0;
  bool starred;
  DateTime get lastEdit => null;
  DateTime get createdAt => null;

  Briefing({@required this.id, @required this.name, this.starred = false});
}
