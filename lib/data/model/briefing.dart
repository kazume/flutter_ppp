import 'package:flutter/foundation.dart';

class Briefing {
  int id;
  String name;
  int sortPosition;

  int numberOfSlides = 0;
  bool starred;
  DateTime lastEdit;
  DateTime createdAt;

  Briefing({@required this.id, @required this.name, this.starred = false});
}
