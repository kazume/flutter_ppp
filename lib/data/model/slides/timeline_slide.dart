import 'package:flutter/foundation.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/table_slide.dart';

class TimelineSlide extends TableSlide {
  TimelineSlide({
    @required int id,
    @required int briefingId,
    @required String name,
  }) : super(id: id, briefingId: briefingId, name: name) {
    type = SlideType.Timeline;
  }
}
