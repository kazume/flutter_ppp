import 'package:flutter/foundation.dart';
import 'package:ppp/data/model/slide.dart';

class ImagesSlide extends Slide {
  ImagesSlide(
      {@required int id, @required int briefingId, @required String name})
      : super(
            id: id, briefingId: briefingId, type: SlideType.Images, name: name);

  @override
  String get editHint => 'arrange, tap to type, swipe to delete';
}
