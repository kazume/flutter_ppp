import 'package:flutter/foundation.dart';
import 'package:ppp/data/model/slide.dart';

class TextSlide extends Slide {
  TextSlide({@required int id, @required int briefingId, @required String name})
      : super(id: id, briefingId: briefingId, type: SlideType.Text, name: name);

  @override
  String get editHint => "tap & type";
}
