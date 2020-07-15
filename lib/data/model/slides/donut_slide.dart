import 'package:flutter/foundation.dart';
import 'package:ppp/data/model/slide.dart';

class DonutSlide extends Slide {
  DonutSlide(
      {@required int id, @required int briefingId, @required String name})
      : super(
            id: id, briefingId: briefingId, type: SlideType.Donut, name: name);

  @override
  String get editHint => 'tap & type, swipe to delete';

  void addSlice({@required String name, @required double value}) {}

  List<DonutSlice> get slices => null;
}

class DonutSlice {
  final String name;
  final double value;

  DonutSlice(this.name, this.value);
}
